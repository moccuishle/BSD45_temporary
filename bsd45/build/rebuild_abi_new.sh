#!/bin/sh
export TMPDIR=/mnt/tmp
export PAL_DISABLE_ASSERTS=1
export PATH=/usr/bin:/bin:$PATH
cd /mnt/edg30
echo ABI_START
rm -f /mnt/tmp/clr/vm/jitinterface.o /mnt/tmp/clr/vm/i386/stublinkerx86.o /mnt/tmp/clr/vm/i386/cgenx86.o /mnt/tmp/clr/vm/i386/jitinterfacex86.o /mnt/tmp/clr/vm/frames.o /mnt/tmp/clr/vm/excep.o /mnt/tmp/clr/vm/virtualcallstub.o
make -j2 -k -f makefile.clr /mnt/tmp/clr/vm/jitinterface.o /mnt/tmp/clr/vm/i386/stublinkerx86.o /mnt/tmp/clr/vm/i386/cgenx86.o /mnt/tmp/clr/vm/i386/jitinterfacex86.o /mnt/tmp/clr/vm/frames.o /mnt/tmp/clr/vm/excep.o /mnt/tmp/clr/vm/virtualcallstub.o > /mnt/tmp/abi_jitif.log 2>&1
echo JITIF_RC=$?
rm -f /mnt/tmp/fjit/fjit/*.o /mnt/tmp/more/asm/jithelp.o /mnt/tmp/more/asm/asmhelpers.o
make -j2 -k -f makefile.fjit > /mnt/tmp/abi_fjit.log 2>&1
echo FJIT_RC=$?
make -j2 -k -f makefile.more > /mnt/tmp/abi_more.log 2>&1
echo MORE_RC=$?
# link_cee.sh links /mnt/tmp/wave2/asm/asmhelpers.o (stale copy), so sync rebuilt object first
cat /mnt/tmp/more/asm/asmhelpers.o > /mnt/tmp/wave2/asm/asmhelpers.o
echo SYNC_ASM_RC=$?
sh /mnt/edg30/link_cee.sh > /mnt/tmp/abi_link_cee.log 2>&1
echo LINK_CEE_RC=$?
gcc -c -o /mnt/tmp/wave2/stubs/extra_stubs.o /mnt/edg30/stubs/extra_stubs.c
gcc -c -o /mnt/tmp/run_host.o /mnt/edg30/stubs/run_host.c
gcc -c -o /mnt/tmp/rt_ctors.o /mnt/edg30/stubs/rt_ctors.c
gcc -Wl,--allow-multiple-definitions /mnt/tmp/cee_partial.o /mnt/tmp/fjit/fjit/fjit.o /mnt/tmp/fjit/fjit/fjitcompiler.o /mnt/tmp/fjit/fjit/fjitencode.o /mnt/tmp/fjit/fjit/fjitverifier.o /mnt/tmp/fjit/fjit/x86fjitasm.o /mnt/tmp/rt_ctors.o /mnt/edg30/libedgrt.a /mnt/sscli/pal-c89/unix/librotor_pal.a /mnt/tmp/run_host.o -o /mnt/tmp/runtime_wks > /mnt/tmp/abi_link2.log 2>&1
echo LINK2_RC=$?
ls /mnt/tmp/runtime_wks
echo ABI_DONE_$(echo OK)
