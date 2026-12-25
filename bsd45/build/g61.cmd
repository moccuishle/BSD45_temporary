set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 6
info registers
printf "TARGET2698\n"
x/60i 0x4d6b2690
printf "CALLER2230\n"
x/48i 0x4d6b2230
printf "STACKD080\n"
x/64wx 0xbfbfd080
