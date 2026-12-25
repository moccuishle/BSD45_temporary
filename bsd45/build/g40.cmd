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
break *0x088a8c1c
commands
silent
printf "EXIT code=%x\n", *(unsigned*)($esp+4)
bt 20
continue
end
break *0x088a26d8
commands
silent
printf "EXITPROCESS code=%x\n", *(unsigned*)($esp+4)
bt 20
continue
end
break *0x088a2760
commands
silent
printf "TERMINATEPROCESS code=%x\n", *(unsigned*)($esp+8)
bt 20
continue
end
break *0x088a837c
commands
silent
printf "ABORT_LIBC\n"
bt 20
continue
end
break *0x083208e4
commands
silent
printf "COMPlusThrowBoot code=%x\n", *(unsigned*)($esp+4)
bt 15
continue
end
break *0x0825dff8
commands
silent
printf "FAILFAST\n"
bt 20
continue
end
break *0x083bb128
commands
silent
printf "JIT_FAILFAST\n"
bt 20
continue
end
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 20
info registers
