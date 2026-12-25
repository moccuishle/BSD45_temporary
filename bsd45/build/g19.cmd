set height 0
set width 200
file /mnt/tmp/runtime_wks
break __abort_execution
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 8
frame 0
info registers
x/24wx $esp
frame 2
printf "JIT2\n"
info registers
x/180i $pc-0x36d
x/32wx $ebp-0x20
x/24wx 0xbfbf55e4
