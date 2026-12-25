set height 0
set width 200
file /mnt/tmp/runtime_wks
break __abort_execution
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 12
frame 0
info registers
printf "OBJMEM\n"
x/32wx 0xb08adbc0
printf "VERIFY\n"
x/8wx 0x4d5f0e84
frame 2
printf "JIT2\n"
info registers
x/90i $pc-0x70
printf "JITSTK\n"
x/40wx $esp
