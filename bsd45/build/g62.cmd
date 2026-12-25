set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
run /mnt/tmp/hello.exe
printf "STOPPED\n"
info registers
printf "M2698\n"
x/120i 0x4d6b2698
