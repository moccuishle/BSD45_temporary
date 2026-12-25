set height 0
set width 200
file /mnt/tmp/runtime_wks
break __abort_execution
commands
silent
printf "M_ABORT\n"
bt 12
continue
end
break *0x084d1160
condition 2 *(unsigned*)($esp+4) == 0x4d5fa238
commands
silent
printf "M_PSW17\n"
continue
end
break *0x084d2db0
condition 3 *(unsigned*)($esp+4) == 0x4d5fa238
commands
silent
printf "M_DP17\n"
continue
end
break *0x08422ccc
condition 4 *(unsigned*)($esp+4) == 0x4d5fa258
commands
silent
printf "M_RCIW17\n"
continue
end
break *0x08421220
condition 5 *(unsigned*)($esp+4) == 0x4d5fa258
commands
silent
printf "M_CRCI17\n"
continue
end
break *0x088216a8
commands
silent
printf "M_JITC\n"
continue
end
break *0x0881db78
condition 7 *(unsigned*)($esp+20) == 0x4d5fa340
run /mnt/tmp/hello.exe
printf "HIT17\n"
bt 25
info registers
x/24wx $esp
printf "PRECODE\n"
x/12xb 0x4d5fa340
set $jt = 0x4d5fa34c + *(int*)0x4d5fa348
printf "JMPT=%x\n", $jt
x/24i $jt
printf "CONT\n"
continue
printf "STOPPED\n"
bt 20
info registers
