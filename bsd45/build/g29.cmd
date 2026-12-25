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
break *0x080c64c0
commands
silent
printf "M_SYSDOM_MAIN\n"
continue
end
break *0x080c8c34
commands
silent
printf "M_INITDOM\n"
continue
end
break *0x080ca9ac
commands
silent
printf "M_SETATTR\n"
continue
end
break *0x0856c420
commands
silent
printf "M_RESOLVE\n"
continue
end
break *0x08786358
commands
silent
printf "M_EXPLICIT\n"
continue
end
break *0x081097b4
commands
silent
printf "M_GETEP\n"
continue
end
break *0x0810b0d4
commands
silent
printf "M_ASMMAIN\n"
continue
end
break *0x081c59c0
commands
silent
printf "M_RUNMAIN\n"
continue
end
break *0x084d1160
commands
silent
printf "M_PreStubWorker\n"
continue
end
break *0x084d2db0
commands
silent
printf "M_DoPrestub\n"
continue
end
break *0x08422ccc
commands
silent
printf "M_RunClassInitWorker\n"
continue
end
break *0x08421a7c
commands
silent
printf "M_DoRunClassInit\n"
continue
end
break *0x08421220
commands
silent
printf "M_CheckRunClassInit\n"
continue
end
break *0x0881db78
commands
silent
set $ar = *(unsigned*)($esp+12)
printf "CDW tgt=%x edx=%x ecx=%x\n", *(unsigned*)($esp+20), *(unsigned*)$ar, *(unsigned*)($ar+4)
continue
end
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 20
info registers
