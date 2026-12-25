set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
break __abort_execution
commands
silent
printf "ABORT\n"
bt 12
continue
end
break *0x0881db78
condition 2 *(unsigned*)($esp+20) == 0x4d5fa340
run /mnt/tmp/hello.exe
printf "HIT17\n"
break *0x083b74ac
commands
silent
printf "MONENTER obj=%x\n", *(unsigned*)($esp+4)
bt 10
info registers
x/16wx $esp
continue
end
break *0x085cd564
commands
silent
printf "AWARELOCK_ENTER this=%x\n", *(unsigned*)($esp+4)
bt 8
continue
end
break *0x085cd724
commands
silent
printf "AWARELOCK_ENTEREPILOG this=%x\n", *(unsigned*)($esp+4)
bt 8
continue
end
break *0x083b8908
commands
silent
printf "MONCONTENTION\n"
bt 8
continue
end
break *0x085f308c
commands
silent
printf "THREAD_WAIT\n"
bt 10
continue
end
break *0x085d6998
commands
silent
printf "CLREVENT_WAIT\n"
bt 10
continue
end
break *0x085ce350
commands
silent
printf "SYNCBLOCK_WAIT\n"
bt 10
continue
end
break *0x088a06f4
commands
silent
printf "WAIT1 obj=%x ms=%x\n", *(unsigned*)($esp+4), *(unsigned*)($esp+8)
bt 8
continue
end
break *0x0889e0a8
condition 11 *(unsigned*)($esp+4) == 0x9002388
commands
silent
printf "CS_TARGET\n"
bt 15
info registers
x/16wx $esp
continue
end
continue
printf "STOPPED\n"
bt 20
info registers
