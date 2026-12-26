set confirm off
set height 0
set width 240
file /mnt/tmp/runtime_wks
handle SIGSEGV stop print
run /mnt/tmp/hello.exe
echo STOP1_116\n
info registers
echo BT1\n
bt 8
continue
echo STOP2_116\n
info registers
echo CODE_AT_EIP\n
x/24i $eip-16
echo STACK\n
x/48wx $esp
echo BT2\n
bt 20
echo G116_END\n
