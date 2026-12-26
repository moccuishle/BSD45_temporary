set confirm off
set height 0
set width 240
file /mnt/tmp/runtime_wks
break *0x083b9414
break *0x0805425c
run /mnt/tmp/hello.exe
echo HIT_THROW\n
info registers
x/12wx $esp
bt 20
echo G107_END\n
