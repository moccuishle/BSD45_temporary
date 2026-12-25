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
printf "GSB_O hdr=%x this=%x\n", *(unsigned*)0x491800f8, *(unsigned*)($esp+4)
bt 6
set $disp = *(unsigned*)0x089285e8
printf "DISP=%x\n", $disp
x/16wx $disp
printf "CURTID=%x\n", *(unsigned*)0x0900101c
continue
end
break *0x085cd564
commands
silent
set $aw = *(unsigned*)($esp+4)
set $curth = *(unsigned*)($ebp-0x194)
printf "AW this=%x held=%x rec=%x holdth=%x trans=%x idx=%x curth=%x\n", $aw, *(unsigned*)$aw, *(unsigned*)($aw+4), *(unsigned*)($aw+8), *(unsigned*)($aw+12), *(unsigned*)($aw+16), $curth
continue
end
continue
printf "STOPPED\n"
bt 12
