set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
break *0x08392008
condition 1 (*(unsigned*)$esp > 0x0834df34) && (*(unsigned*)$esp < 0x0834e7e0)
commands
silent
printf "INS key=%x val=%x ret=%x\n", *(unsigned*)($esp+8), *(unsigned*)($esp+12), *(unsigned*)$esp
continue
end
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 10
