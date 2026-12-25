set height 0
set width 200
file /mnt/tmp/runtime_wks
break __abort_execution
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 10
frame 7
printf "JIT7\n"
info registers
x/140i $pc-0x120
printf "STK7\n"
x/48wx $esp
frame 6
printf "CALLEE6\n"
info registers
