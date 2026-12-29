#!/bin/sh
export PATH=/usr/bin:/bin:$PATH
echo T99_START
cd /mnt/tmp
/mnt/tmp/csc_wks -nologo -out:/mnt/tmp/diag15.exe /mnt/edg30/s583_diag.cs
echo CSC_RC=$?
cd /mnt/tmp
export PAL_DISABLE_ASSERTS=1
/mnt/tmp/runtime_wks /mnt/tmp/diag15.exe
echo DIAG_RC=$?
echo T99_DONE
