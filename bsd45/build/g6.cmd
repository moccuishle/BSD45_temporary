set height 0
set width 200
file /mnt/tmp/runtime_wks
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 6
info registers
x/i $pc
x/12i $pc
frame 1
printf "CALLERJIT\n"
x/28i $pc-0x50
info registers
printf "CALLERSTACK\n"
x/16wx $esp
