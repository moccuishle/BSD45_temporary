set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x0881dbe4
ignore 1 24
run /mnt/tmp/hello.exe
echo AT25\n
delete 1
break *0x4906a01c
continue
echo AT_STG2\n
info registers
x/20wx $ecx
set $vt = *(unsigned int*)($ecx+0xc)
echo VT\n
x/1wx $vt
x/40i $vt
bt 12
echo G87_END\n
