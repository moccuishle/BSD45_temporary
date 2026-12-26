set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x0881dbe4
ignore 1 24
run /mnt/tmp/hello.exe
echo AT25\n
delete 1
break *0x4d5f2fac
continue
echo AT_STUB\n
x/4i $pc
break *0x4906a01c
continue
echo AT_TGT2\n
info registers
x/80i $pc
bt 15
echo G86_END\n
