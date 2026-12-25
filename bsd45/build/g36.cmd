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
info registers
printf "STACK\n"
x/16wx $esp
printf "MEM_NEAR\n"
x/28wx 0x491800c0
printf "JITCODE\n"
x/24i 0x4d6429c0
printf "CALLER_BT\n"
bt 8
continue
end
continue
printf "STOPPED\n"
bt 12
