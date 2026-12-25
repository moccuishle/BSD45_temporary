set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
break *0x888665c
commands
silent
printf "RAISE code=%x flags=%x nargs=%x info=%x\n", *(unsigned*)($esp+4), *(unsigned*)($esp+8), *(unsigned*)($esp+12), *(unsigned*)($esp+16)
bt 6
continue
end
break *0x888690c
commands
silent
printf "BOTTOM thread=%x bottom=%x\n", $eax, *(unsigned*)($eax+0x17c)
continue
end
break *0x868a494
commands
silent
printf "RF_ENTER ebx=%x esp=%x\n", $ebx, $esp
continue
end
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 12
info registers
