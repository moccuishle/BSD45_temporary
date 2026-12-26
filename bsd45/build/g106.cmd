set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x08322d8c
run /mnt/tmp/hello.exe
echo AT_FIRST_THROW\n
x/8wx $esp
p/x *(unsigned int*)$esp
info registers ebp esp eip
echo G106_END\n
