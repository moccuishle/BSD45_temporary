set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x0881dbe4
ignore 1 24
run /mnt/tmp/hello.exe
echo AT25\n
delete 1
break *0x900998c
continue
echo AT_900998C\n
info registers
x/16i $pc
x/16wx $eax
x/16wx $ecx
x/16wx $edx
x/12wx $esp
bt 12
echo G89_END\n
