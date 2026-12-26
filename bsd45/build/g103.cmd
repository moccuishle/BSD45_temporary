set confirm off
set height 0
set width 240
file /mnt/tmp/runtime_wks
break *0x08322d8c
ignore 1 1
run /mnt/tmp/hello.exe
echo TYPE_LOAD_THROW\n
p/x *(unsigned int*)($esp+4)
bt 25
delete
break *0x0832518c
continue
echo AT_DCHW\n
set $t2 = *(unsigned int*)($esp+8)
p/x $t2
x/20wx $t2-4
set $s2 = *(unsigned int*)($t2+0x10)
p/x $s2
x/100uh $s2+4
echo G103_END\n
