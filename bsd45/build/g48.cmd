set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
break *0x8886904
commands
silent
printf "SET ret=%x arg=%x\n", *(unsigned*)$esp, *(unsigned*)($esp+4)
continue
end
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 8
info registers
