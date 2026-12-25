set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x088765e4
run /mnt/tmp/hello.exe
printf "HITABORT\n"
bt 20
info registers
x/12i $pc-0x10
printf "ARGSTACK\n"
x/32wx $esp
