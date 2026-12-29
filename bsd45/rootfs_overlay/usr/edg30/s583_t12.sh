#!/bin/sh
export PAL_DISABLE_ASSERTS=1
export PATH=/usr/bin:/bin:$PATH
cd /mnt/tmp
echo T77_START
/mnt/tmp/csc_wks -nologo -out:/mnt/tmp/diag12.exe /mnt/edg30/s583_diag.cs > /mnt/tmp/csc_d12.out 2>&1
echo CSC_RC=$?
cat /mnt/tmp/csc_d12.out
rm -rf /tmp/.rotor-pal-*
/mnt/tmp/runtime_wks /mnt/tmp/diag12.exe
echo D12_RC=$?
echo T77_DONE
