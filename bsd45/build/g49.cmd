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
break *0x888689f
commands
silent
printf "END rec=%x next=%x ret=%x\n", *(unsigned*)($ebp+8), $esi, *(unsigned*)($ebp+4)
continue
end
break *0x8886913
commands
silent
printf "SET old=%x new=%x ret=%x\n", *(unsigned*)($eax+0x17c), $edx, *(unsigned*)($ebp+4)
continue
end
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 6
info registers
