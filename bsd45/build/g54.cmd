set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
break *0x08189a4c
commands
silent
printf "CDWWH esp=%x bottom=%x\n", $esp, *(unsigned*)0x0900a57c
continue
end
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 6
info registers
