set height 0
set width 200
file /mnt/tmp/runtime_wks
break __abort_execution
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 15
frame 0
info registers
printf "CODE0\n"
x/24i $pc-0x30
printf "MEM0\n"
x/64bx $pc-0x10
printf "STK0\n"
x/32wx $esp
frame 2
printf "FRAME2\n"
info registers
x/24i $pc-0x24
