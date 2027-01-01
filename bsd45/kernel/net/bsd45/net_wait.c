/*
 * net_wait.c - readiness waiters for BSD45 sockets.
 *
 * A socket syscall never sleeps inside the Lite2 stack.  read/recv/accept/
 * connect wrappers in guest libc retry the non-blocking syscall and call
 * sock_wait(fd, events, timeout) between retries.  sock_wait checks readiness
 * under net_lock and either returns immediately or parks the calling TCB with
 * a waiter record; protocol wakeups (sowakeup -> net_socket_notify) and the
 * per-tick timeout scan wake exactly that TCB and write the result into its
 * saved user context, mirroring the pipe wait protocol.
 */
#include <sys/um_private.h>
#include <sys/kernel.h>
#include <sys/socket.h>
#include <sys/protosw.h>
#include <sys/socketvar.h>
#include <sys/mbuf.h>
#include <sys/errno.h>

#include "net_compat.h"

extern unsigned clock_get_ticks(void);
extern void kthread_block_tcb(void *wchan);
extern void proc_sched(void);
extern int smp_bkl_try_drop(void);

#define	NET_EV_READ	0x1
#define	NET_EV_WRITE	0x2

#define	NET_NWAITERS	512

struct net_waiter {
	int		nw_used;
	struct socket	*nw_so;
	unsigned	nw_events;
	struct process	*nw_p;
	struct kthread	*nw_t;
	struct sysregs	*nw_regs;
	unsigned	nw_deadline;
	int		nw_ready_result;
};

static struct net_waiter net_waiters[NET_NWAITERS];

static struct sysregs *
net_tcb_regs(struct kthread *t)
{
	if (t->t_proc != 0 && t->t_tid == t->t_proc->uk_pid)
		return (&t->t_proc->uk_regs);
	return (&t->t_regs);
}

static int
net_so_ready(struct socket *so, unsigned events)
{
	if (so == 0)
		return (0);
	if ((events & NET_EV_READ) && soreadable(so))
		return (1);
	if ((events & NET_EV_WRITE) && sowriteable(so))
		return (1);
	return (0);
}

int
net_wait_init(void)
{
	int i;

	for (i = 0; i < NET_NWAITERS; i++) {
		net_waiters[i].nw_used = 0;
		net_waiters[i].nw_so = 0;
		net_waiters[i].nw_p = 0;
		net_waiters[i].nw_t = 0;
		net_waiters[i].nw_regs = 0;
		net_waiters[i].nw_deadline = 0;
		net_waiters[i].nw_ready_result = 0;
	}
	return (0);
}

/*
 * Wake one waiter record.  Caller holds net_lock.  The waiter slot is
 * cleared before touching the process so close/exit/cancel cannot see a
 * stale waiter once the TCB is runnable.
 */
static void
net_wait_wake_slot(struct net_waiter *w, int result)
{
	struct process *p;
	struct kthread *t;
	struct sysregs *regs;
	int ready_result;

	if (!w->nw_used)
		return;
	p = w->nw_p;
	t = w->nw_t;
	regs = w->nw_regs;
	ready_result = w->nw_ready_result;
	w->nw_used = 0;
	w->nw_so = 0;
	w->nw_events = 0;
	w->nw_p = 0;
	w->nw_t = 0;
	w->nw_regs = 0;
	w->nw_deadline = 0;
	w->nw_ready_result = 0;

	if (result == 0)
		result = ready_result;
	if (p == 0 || t == 0 || regs == 0)
		return;
	if (!t->t_used || KT_BASE(t->t_state) != KT_BLOCK)
		return;
	if (p->uk_state == P_STOPPED || p->uk_state == P_FREE ||
	    p->uk_state == P_EXITING || p->uk_state == P_ZOMBIE)
		return;
	tf_ret(regs) = (unsigned)result;
	if (p->uk_state == P_BLOCKED)
		p->uk_state = P_RUN;
	t->t_sleep_ticks++;
	sched_on_wake(t);
	sched_runnable(t, t->t_oncpu >= 0 ? t->t_oncpu : cpu_id());
	t->t_wchan = 0;
	if (t->t_oncpu >= 0)
		smp_resched_cpu(t->t_oncpu);
}

static int
net_wait_any(struct socket *so, unsigned events)
{
	int i, ready = 0;

	for (i = 0; i < NET_NWAITERS; i++) {
		if (net_waiters[i].nw_used && net_waiters[i].nw_so == so &&
		    (net_waiters[i].nw_events & events))
			ready = 1;
	}
	return (ready);
}

void
net_socket_notify(struct socket *so)
{
	int i;

	if (so == 0)
		return;
	if (!net_wait_any(so, NET_EV_READ | NET_EV_WRITE))
		return;
	for (i = 0; i < NET_NWAITERS; i++) {
		if (net_waiters[i].nw_used && net_waiters[i].nw_so == so)
			net_wait_wake_slot(&net_waiters[i], 0);
	}
}

void
net_socket_close_notify(struct socket *so)
{
	net_socket_notify(so);
}

void
net_wait_timer(void)
{
	unsigned now = clock_get_ticks();
	int i;

	for (i = 0; i < NET_NWAITERS; i++) {
		if (!net_waiters[i].nw_used || net_waiters[i].nw_deadline == 0)
			continue;
		if ((int)(now - net_waiters[i].nw_deadline) >= 0)
			net_wait_wake_slot(&net_waiters[i], -ETIMEDOUT);
	}
}

void
net_wait_cancel_proc(struct process *p)
{
	int i;

	if (p == 0)
		return;
	net_lock_enter();
	for (i = 0; i < NET_NWAITERS; i++) {
		if (net_waiters[i].nw_used && net_waiters[i].nw_p == p) {
			net_waiters[i].nw_used = 0;
			net_waiters[i].nw_so = 0;
			net_waiters[i].nw_p = 0;
			net_waiters[i].nw_t = 0;
			net_waiters[i].nw_regs = 0;
			net_waiters[i].nw_deadline = 0;
			net_waiters[i].nw_ready_result = 0;
		}
	}
	net_lock_exit();
}

void
net_wait_cancel_tcb(struct kthread *t)
{
	int i;

	if (t == 0)
		return;
	net_lock_enter();
	for (i = 0; i < NET_NWAITERS; i++) {
		if (net_waiters[i].nw_used && net_waiters[i].nw_t == t)
			net_wait_wake_slot(&net_waiters[i], -EINTR);
	}
	net_lock_exit();
}

/*
 * Wait for readiness.  Called from the sock_wait syscall with the BKL held.
 * timeout is in 100 Hz ticks: <0 infinite, 0 immediate poll, >0 deadline.
 * Returns 0 ready, -EWOULDBLOCK for timeout==0 not ready, -ETIMEDOUT,
 * -EBADF for a bad descriptor, or -ENOMEM if the waiter table is full.
 * Does not return when it parks the TCB (proc_sched resumes user directly).
 */
int
net_sock_wait_ex(int fd, unsigned events, int timeout, struct sysregs *r,
    int ready_result)
{
	struct process *p = cur;
	struct kthread *t = cur_thread;
	int idx, i, slot = -1, had;
	struct socket *so;
	struct net_waiter *w;
	struct sysregs *saved;

	if (p == 0 || t == 0)
		return (-EINVAL);
	if (events == 0 || (events & ~(NET_EV_READ | NET_EV_WRITE)) != 0)
		return (-EINVAL);
	if (net_fd_acquire(fd, &idx) != 0)
		return (-EBADF);

	net_lock_enter();
	so = net_socket_ptr(idx);
	if (so == 0) {
		net_lock_exit();
		net_socket_put(idx);
		return (-EBADF);
	}
	if (net_so_ready(so, events)) {
		net_lock_exit();
		net_socket_put(idx);
		return (0);
	}
	if (timeout == 0) {
		net_lock_exit();
		net_socket_put(idx);
		return (-EWOULDBLOCK);
	}
	for (i = 0; i < NET_NWAITERS; i++) {
		if (!net_waiters[i].nw_used) {
			slot = i;
			break;
		}
	}
	if (slot < 0) {
		net_lock_exit();
		net_socket_put(idx);
		return (-ENOMEM);
	}
	w = &net_waiters[slot];
	w->nw_used = 1;
	w->nw_so = so;
	w->nw_events = events;
	w->nw_p = p;
	w->nw_t = t;
	w->nw_ready_result = ready_result;
	saved = net_tcb_regs(t);
	w->nw_regs = saved;
	*saved = *r;
	if (timeout > 0)
		w->nw_deadline = clock_get_ticks() + (unsigned)timeout;
	else
		w->nw_deadline = 0;

	/*
	 * Drop our temporary socket reference while net_lock is held.  The
	 * fd's own reference cannot be removed yet because close() must take
	 * net_lock to release it, so refcnt stays >= 1 here.
	 */
	net_socket_put_locked(idx);

	/*
	 * Drop the BKL before parking.  Publishing the waiter and marking the
	 * TCB blocked while net_lock is held closes the lost-wakeup window:
	 * a waker on another CPU cannot acquire net_lock until we unlock,
	 * and by then t_state is KT_BLOCK.
	 */
	had = smp_bkl_try_drop();
	kthread_block_tcb(0);
	net_lock_exit();
	proc_sched();
	/* NOTREACHED */
	(void)had;
	return (0);
}

int
net_sock_wait(int fd, unsigned events, int timeout, struct sysregs *r)
{
	return (net_sock_wait_ex(fd, events, timeout, r, 0));
}
