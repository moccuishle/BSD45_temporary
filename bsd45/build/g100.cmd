set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
handle SIGSEGV stop print
run /mnt/tmp/hello.exe
echo CRASHED\n
info registers
x/24wx $esp
bt 30
x/16i $eip-8
echo G100_END\n
