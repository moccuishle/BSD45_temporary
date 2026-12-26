set confirm off
set height 0
set width 240
file /mnt/tmp/runtime_wks
handle SIGSEGV stop print
run /mnt/tmp/hello.exe
echo CRASH_113\n
info registers
echo MD_490956F0\n
x/8wx 0x490956f0
echo GLOBALS\n
x/12wx 0x0892892c
echo MT_4DA060C_AND_4DA2600C\n
x/4wx 0x4da06c0c
x/8wx 0x4da2600c
echo CALLER_CODE\n
x/56i 0x4da6da80
echo TARGET_BEFORE\n
x/48i 0x4909a180
echo TARGET_MEM\n
x/20wx 0x4909a180
echo PRECODE\n
x/4wx 0x4da0d5a4
echo TARGET2\n
x/8i 0x902340c
echo G113_END\n
