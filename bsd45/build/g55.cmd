set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
break *0x888686a
commands
silent
printf "TRY rec=%x old=%x ret=%x\n", $ebx, $edx, *(unsigned*)($ebp+4)
continue
end
disable 1
break *0x888689f
commands
silent
printf "END rec=%x next=%x ret=%x\n", *(unsigned*)($ebp+8), $esi, *(unsigned*)($ebp+4)
continue
end
disable 2
break *0x8886913
commands
silent
printf "SET old=%x new=%x ret=%x\n", *(unsigned*)($eax+0x17c), $edx, *(unsigned*)($ebp+4)
continue
end
disable 3
break *0x08189a4c
ignore 4 25
run /mnt/tmp/hello.exe
printf "WIN_START esp=%x bot=%x\n", $esp, *(unsigned*)0x0900a57c
enable 1
enable 2
enable 3
disable 4
break *0x08189a4c
continue
printf "WIN_END esp=%x bot=%x\n", $esp, *(unsigned*)0x0900a57c
disable 1
disable 2
disable 3
disable 5
continue
printf "STOPPED\n"
bt 6
info registers
