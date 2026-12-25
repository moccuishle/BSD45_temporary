set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x0887d4f4
break *0x088a7e28
run /mnt/tmp/hello.exe
printf "HITABORT\n"
bt 20
info registers
x/12i $pc-0x10
printf "ARGSTACK\n"
x/40wx $esp
