set confirm off
set height 0
set width 240
file /mnt/tmp/runtime_wks
handle SIGSEGV stop print
run /mnt/tmp/hello.exe
echo CRASH_115\n
info registers
echo CODE_AROUND_EIP\n
x/48i $eip-32
echo RAW_BYTES\n
x/48xb $eip-16
echo STACK\n
x/48wx $esp
echo EBP_FRAME\n
x/12wx $ebp-8
echo G115_END\n
