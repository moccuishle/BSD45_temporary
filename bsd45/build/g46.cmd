set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
break *0x8886913 if $edx < 0x80000000
commands
silent
printf "SET_BAD thread=%x old=%x new=%x\n", $eax, *(unsigned*)($eax+0x17c), $edx
bt 8
continue
end
break *0x888686a if $edx < 0x80000000
commands
silent
printf "TRY_BAD rec=%x old=%x next=%x\n", $ebx, $edx, *(unsigned*)$ebx
bt 8
continue
end
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 12
info registers
