set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x0881dbe4
ignore 1 24
run /mnt/tmp/hello.exe
echo AT25\n
delete 1
break *0x084d2d8a
continue
echo AT_DBP_RET\n
set $pt = *(unsigned int*)($ebp-0x10)
echo PT_ADDR\n
x/1wx $pt
echo PT_CODE\n
x/70i $pt
break *$pt
continue
echo AT_STABLE_CODE\n
info registers
x/16wx $esp
bt 14
echo G95_END\n
