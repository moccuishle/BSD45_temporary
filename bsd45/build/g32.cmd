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
bt 8
break *0x083afbc4
commands
silent
printf "IC mt=%x\n", *(unsigned*)($esp+4)
continue
end
break *0x08421220
commands
silent
printf "CRCI mt=%x\n", *(unsigned*)($esp+4)
continue
end
break *0x08421a7c
commands
silent
printf "DRCI mt=%x\n", *(unsigned*)($esp+4)
continue
end
break *0x08422ccc
commands
silent
printf "RCIW mt=%x md=%x\n", *(unsigned*)($esp+4), *(unsigned*)($esp+8)
continue
end
break *0x084d2db0
commands
silent
printf "DP md=%x mt=%x\n", *(unsigned*)($esp+4), *(unsigned*)($esp+8)
continue
end
break *0x084d1160
commands
silent
printf "PSW frame=%x\n", *(unsigned*)($esp+4)
continue
end
break *0x084d3564
commands
silent
printf "MJW md=%x\n", *(unsigned*)($esp+4)
continue
end
break *0x088216a8
commands
silent
printf "JITC\n"
continue
end
break *0x0881db78
commands
silent
set $ar = *(unsigned*)($esp+12)
printf "CDW tgt=%x edx=%x ecx=%x\n", *(unsigned*)($esp+20), *(unsigned*)$ar, *(unsigned*)($ar+4)
continue
end
break *0x0887f930
commands
silent
printf "THROW\n"
continue
end
break *0x088a06f4
commands
silent
printf "WAIT1 obj=%x ms=%x\n", *(unsigned*)($esp+4), *(unsigned*)($esp+8)
continue
end
break *0x088a072c
commands
silent
printf "WAITM\n"
continue
end
break *0x088a0cdc
commands
silent
printf "SLEEP ms=%x\n", *(unsigned*)($esp+4)
continue
end
break *0x0889e0a8
commands
silent
printf "CSENTER cs=%x\n", *(unsigned*)($esp+4)
continue
end
break *0x083b74ac
commands
silent
printf "MONENTER\n"
continue
end
break *0x083b7c28
commands
silent
printf "MONEXIT\n"
continue
end
break *0x0837a104
commands
silent
printf "GC\n"
continue
end
break *0x08378050
commands
silent
printf "AOBJ mt=%x\n", *(unsigned*)($esp+4)
continue
end
break *0x083b26c0
commands
silent
printf "JITNEW cls=%x\n", *(unsigned*)($esp+4)
continue
end
break *0x083b3d88
commands
silent
printf "JITNEWARR1 cls=%x n=%x\n", *(unsigned*)($esp+4), *(unsigned*)($esp+8)
continue
end
break *0x084262b8
commands
silent
printf "MTALLOC mt=%x\n", *(unsigned*)($esp+4)
continue
end
continue
printf "STOPPED\n"
bt 20
info registers
