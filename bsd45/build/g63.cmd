set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
run /mnt/tmp/hello.exe
printf "STOPPED\n"
info registers
printf "CELL4FF\n"
x/64wx 0x4909ff00
printf "CELLA40\n"
x/40wx 0x490a0000
printf "OBJ\n"
x/16wx 0x4918581c
printf "MT\n"
x/32wx 0x4d69bf18
printf "STACK\n"
x/48wx 0xbfbfd080
