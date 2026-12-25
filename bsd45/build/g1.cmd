set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x83e8a84 if *(unsigned int*)(+12) == 0x2000033 || *(unsigned int*)(+12) == 0x200009b || *(unsigned int*)(+12) == 0x200009c
commands
silent
printf "FCI_ENTRY tok=%x scope=%x\n", *(unsigned int*)(+12), *(unsigned int*)(+8)
bt 8
continue
end
break *0x83d1b64
commands
silent
if  == 0
printf "FC_NULL caller=%x\n", *(unsigned int*)()
bt 8
end
continue
end
break *0x8323c8c if *(unsigned int*)(+4) == 0x8007000B
commands
silent
printf "THROWHR_BADIMG caller=%x\n", *(unsigned int*)()
bt 8
continue
end
run /mnt/tmp/hello.exe
