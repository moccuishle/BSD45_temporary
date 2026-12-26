set confirm off
set height 0
set width 240
file /mnt/tmp/runtime_wks
break *0x08322d8c
run /mnt/tmp/hello.exe
echo FIRST_THROW\n
p/x *(unsigned int*)($esp+4)
bt 30
echo G104_END\n
