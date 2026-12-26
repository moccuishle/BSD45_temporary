set confirm off
set height 0
set width 240
file /mnt/tmp/runtime_wks
handle SIGSEGV stop print
run /mnt/tmp/hello.exe
echo CRASH_111\n
info registers
x/24i $eip-4
x/32xb $eip-4
echo PRECODE_TARGET\n
x/6i 0x4da0d5a4
x/8xb 0x4da0d5a4
echo CALLER_OBJ\n
x/12wx 0x491818c0-4
echo OTHER_OBJ\n
x/12wx 0x49181ff8-4
echo CLASS_MT\n
x/8wx 0x4da2600c
echo G111_END\n
