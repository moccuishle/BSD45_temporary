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
x/20wx $edx-16
printf "ALLOCPTR\n"
x/4wx 0x8952670
frame 2
printf "JIT2\n"
info registers
x/120i $pc-0x80
printf "JITSTK\n"
x/48wx $esp
