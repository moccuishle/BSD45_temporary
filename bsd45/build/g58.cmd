set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 12
info registers
printf "JITCODE\n"
x/30i 0x4d6b21d0
printf "OBJ\n"
x/16wx 0x491857f0
printf "MD\n"
x/16wx 0x4d69bf00
printf "STACK\n"
x/48wx 0xbfbfd0c0
