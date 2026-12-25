set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
break __abort_execution
commands
silent
printf "ABORT\n"
bt 12
continue
end
break *0x0881db78
condition 2 *(unsigned*)($esp+20) == 0x4d5fa340
run /mnt/tmp/hello.exe
printf "HIT17\n"
break *0x085d0748
condition 3 *(unsigned*)($esp+4) == 0x491800f8
commands
silent
printf "GSB_O hdr=%x\n", *(unsigned*)0x491800f8
printf "STRCLASS=%x OBJCLASS=%x\n", *(unsigned*)0x08928608, *(unsigned*)0x08928600
printf "JIT\n"
x/48i 0x4d6429e8
printf "MT_FIELDS\n"
x/12wx 0x4d5f9a44
printf "MT_OTHER\n"
x/8wx 0x4d5f675c
printf "OBJ\n"
x/12wx 0x491800fc
continue
end
continue
printf "STOPPED\n"
bt 12
