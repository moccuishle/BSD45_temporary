set confirm off
set height 0
set width 240
file /mnt/tmp/runtime_wks
handle SIGSEGV stop print
run /mnt/tmp/hello.exe
echo CRASH_114\n
info registers
bt 40
echo CODE_AT_EIP\n
x/32i $eip-12
echo STACK\n
x/32wx $esp
echo SYMS\n
info symbol $eip
echo G114_END\n
