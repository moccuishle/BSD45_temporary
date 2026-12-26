set confirm off
set height 0
set width 240
file /mnt/tmp/runtime_wks
break *0x0813b0a1
run /mnt/tmp/hello.exe
echo AT_GETRESOURCE_STORE\n
info registers
bt 30
x/48wx $ebp
echo G108_END\n
