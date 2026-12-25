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
break *0x085cd564
commands
silent
set $aw = *(unsigned*)($esp+4)
set $curth = *(unsigned*)($ebp-0x194)
printf "AW this=%x held=%x rec=%x holdth=%x trans=%x idx=%x curth=%x\n", $aw, *(unsigned*)$aw, *(unsigned*)($aw+4), *(unsigned*)($aw+8), *(unsigned*)($aw+12), *(unsigned*)($aw+16), $curth
x/8wx $aw
printf "OBJ\n"
x/16wx 0x491800f0
printf "BT\n"
bt 8
continue
end
break *0x085d6998
commands
silent
printf "CLREVENT_WAIT\n"
bt 8
continue
end
continue
printf "STOPPED\n"
bt 12
