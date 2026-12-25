set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
run /mnt/tmp/hello.exe
printf "STOPPED\n"
info registers
printf "STACKLOW\n"
x/48wx $esp-64
printf "EBPAREA\n"
x/40wx $ebp-32
printf "EIPCODE\n"
x/16i $eip
