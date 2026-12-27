/*
 * eh_tls.c - per-thread storage for the EDG C++ exception-handling state
 * (S577-18).  See eh_tls.h for the background.
 *
 * Compiled straight with /usr/bin/gcc by makefile.rt (no cfe translation);
 * plain C89 plus the BSD45 libc pthread TLS calls.  There is no destructor:
 * each live thread allocates its block once on first EH use and keeps it for
 * its lifetime (a few dozen bytes), which avoids any use-after-free when the
 * state is touched during thread teardown.
 */
#include "eh_tls.h"

extern int pthread_key_create(int *key, void (*destructor)(void *));
extern void *pthread_getspecific(int key);
extern int pthread_setspecific(int key, const void *value);
extern void *calloc(unsigned int n, unsigned int size);

static int __edg_eh_key = -1;

struct __edg_eh_tls_state *
__edg_eh_state(void)
{
    struct __edg_eh_tls_state *st;
    int k;

    if (__edg_eh_key < 0) {
        k = -1;
        if (pthread_key_create(&k, 0) == 0)
            __edg_eh_key = k;
    }
    if (__edg_eh_key < 0)
        return (struct __edg_eh_tls_state *)0;
    st = (struct __edg_eh_tls_state *)pthread_getspecific(__edg_eh_key);
    if (st == (struct __edg_eh_tls_state *)0) {
        st = (struct __edg_eh_tls_state *)calloc(1, sizeof *st);
        if (st != (struct __edg_eh_tls_state *)0)
            (void)pthread_setspecific(__edg_eh_key, st);
    }
    return st;
}

void *
__edg_eh_stack_slot(void)
{
    struct __edg_eh_tls_state *st;

    st = __edg_eh_state();
    if (st == (struct __edg_eh_tls_state *)0)
        return (void *)0;
    return (void *)&st->stack_entry;
}

/*
 * S578: ResumeAtJitEHHelper jumps directly into a JIT catch handler with a
 * fresh stack pointer, abandoning the native EDG C++ frames that were active
 * on the unwound path (SEH dispatch, filters, ResumeAtJitEH...).  Those
 * frames never run their epilogues, so the thread's EH stack top is left
 * pointing into stack memory that is about to be reused; the next EDG
 * throw then walks a stale an_eh_stack_entry and crashes.  Walk the chain
 * (next is at offset 0 for every entry kind) and drop every entry located
 * below the new stack pointer, leaving the innermost entry that belongs to
 * a live frame above it.
 */
void
__edg_eh_stack_trim(void *new_esp)
{
    void *slot;
    unsigned char *p;
    unsigned long sp;

    slot = __edg_eh_stack_slot();
    if (slot == (void *)0)
        return;
    sp = (unsigned long)new_esp;
    p = *(unsigned char **)slot;
    while (p != (unsigned char *)0 && (unsigned long)p < sp)
        p = *(unsigned char **)p;
    *(unsigned char **)slot = p;
}
