set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x0881dbe4
ignore 1 24
run /mnt/tmp/hello.exe
echo AT25\n
delete 1
break *0x0901cb8c
continue
echo AT_STG3\n
info registers
x/8i $pc
x/16wx $ecx
set $t3 = *(unsigned int*)($ecx+0x10)
echo T3\n
x/1wx $t3
x/60i $t3
bt 12
echo G88_END\n
