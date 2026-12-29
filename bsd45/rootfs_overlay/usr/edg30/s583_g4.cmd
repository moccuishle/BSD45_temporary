set confirm off
set height 0
set width 240
file /mnt/tmp/runtime_wks
run /mnt/tmp/mfmt.exe
echo ===CAUGHT===\n
info registers
x/4wx 0x49183ce4
x/24i 0x5ba5a31c
x/24i 0x490ab011
x/16wx 0x5ba5a0f0
x/16wx 0xbfbfe480
quit
