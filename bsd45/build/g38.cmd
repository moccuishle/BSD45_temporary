set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
break __abort_execution
commands
silent
printf "ABORT\n"
bt 15
continue
end
break *0x0881db78
commands
silent
printf "CDW tgt=%x\n", *(unsigned*)($esp+20)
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
break *0x081813f0
commands
silent
printf "M_EXECEXE\n"
continue
end
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 20
info registers
