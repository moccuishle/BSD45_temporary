set height 0
set width 200
file /mnt/tmp/runtime_wks
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 5
frame 0
info registers
printf "CODE0\n"
x/16i $pc-0x20
printf "MEM0\n"
x/48bx $pc-0x10
frame 1
printf "JIT1\n"
info registers
x/40i $pc-0x60
printf "JITSTACK1\n"
x/32wx $esp
printf "FRAME2\n"
frame 2
info registers
bt 8
