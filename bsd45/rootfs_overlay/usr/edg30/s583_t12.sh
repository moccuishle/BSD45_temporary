#!/bin/sh
export PAL_DISABLE_ASSERTS=1
export PATH=/usr/bin:/bin:$PATH
cd /mnt/tmp
echo T52_START
/mnt/tmp/csc_wks -nologo -out:/mnt/tmp/s583test.exe /mnt/edg30/s583_diag.cs
echo SCC_RC=$?
rm -rf /tmp/.rotor-pal-*
/mnt/edg30/gdb-4.7.LBL/gdb/gdb -batch -x /mnt/edg30/s583_g4.cmd > /mnt/tmp/s583_g4.out 2>&1
echo GDB_RC=$?
cat /mnt/tmp/s583_g4.out
echo T52_DONE
