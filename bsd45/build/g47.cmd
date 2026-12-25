set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
break *0x8886913 if $edx == 0x995c8b8
commands
silent
printf "SET_BAD thread=%x old=%x new=%x caller=%x\n", $eax, *(unsigned*)($eax+0x17c), $edx, *(unsigned*)($ebp+4)
continue
end
break *0x888686a if $edx == 0x995c8b8
commands
silent
printf "TRY_BAD rec=%x old=%x caller=%x\n", $ebx, $edx, *(unsigned*)($ebp+4)
continue
end
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 6
info registers
