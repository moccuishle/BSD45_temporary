set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 15
info registers
