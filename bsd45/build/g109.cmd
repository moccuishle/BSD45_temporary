set confirm off
set height 0
set width 240
file /mnt/tmp/runtime_wks
handle SIGSEGV stop print
run /mnt/tmp/hello.exe
echo CRASH_109\n
info registers
x/20i $eip-20
x/40wx $esp
bt 25
echo G109_END\n
