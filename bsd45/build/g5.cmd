set height 0
set width 200
file /mnt/tmp/runtime_wks
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 4
frame 2
info registers
x/24i $pc-0x21
printf "STACK4\n"
x/24wx $esp
printf "CALLTGT\n"
x/4wx $eax
