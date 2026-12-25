set height 0
set width 200
file /mnt/tmp/runtime_wks
break __abort_execution
break *0x081813f0
commands
silent
shell echo M_EXE >> /mnt/tmp/trace_g25.txt
continue
end
break *0x080c64c0
commands
silent
shell echo M_SYSDOM >> /mnt/tmp/trace_g25.txt
continue
end
break *0x0810b0d4
commands
silent
shell echo M_ASMMAIN >> /mnt/tmp/trace_g25.txt
continue
end
break *0x081c59c0
commands
silent
shell echo M_RUNMAIN >> /mnt/tmp/trace_g25.txt
continue
end
break *0x0881db78
commands
silent
shell echo M_CDW >> /mnt/tmp/trace_g25.txt
continue
end
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 12
info registers
