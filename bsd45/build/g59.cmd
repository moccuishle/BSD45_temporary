set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 4
info registers
printf "JIT_2220\n"
x/40i 0x4d6b2220
printf "JIT_BYTES\n"
x/24wx 0x4d6b2220
