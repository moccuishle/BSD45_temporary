set height 0
set width 200
file /mnt/tmp/runtime_wks
break __abort_execution
break *0x080c64c0
commands
silent
shell echo M_SYSDOM >> /mnt/tmp/trace_g26.txt
continue
end
break *0x080c8c34
commands
silent
shell echo M_INITDOM >> /mnt/tmp/trace_g26.txt
continue
end
break *0x080ca9ac
commands
silent
shell echo M_SETATTR >> /mnt/tmp/trace_g26.txt
continue
end
break *0x0856c420
commands
silent
shell echo M_RESOLVE >> /mnt/tmp/trace_g26.txt
continue
end
break *0x08786358
commands
silent
shell echo M_EXPLICIT >> /mnt/tmp/trace_g26.txt
continue
end
break *0x081097b4
commands
silent
shell echo M_GETEP >> /mnt/tmp/trace_g26.txt
continue
end
break *0x081c59c0
commands
silent
shell echo M_RUNMAIN >> /mnt/tmp/trace_g26.txt
continue
end
break *0x0810b0d4
commands
silent
shell echo M_ASMMAIN >> /mnt/tmp/trace_g26.txt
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
bt 12
info registers
