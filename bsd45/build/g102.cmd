set confirm off
set height 0
set width 240
file /mnt/tmp/runtime_wks
break *0x08322d8c
run /mnt/tmp/hello.exe
echo AT_THROW1\n
set $t1 = *(unsigned int*)($esp+4)
p/x $t1
x/20wx $t1-4
set $s1 = *(unsigned int*)($t1+0x10)
p/x $s1
x/80uh $s1+4
echo MSG1_END\n
delete
break *0x0832518c
continue
echo AT_DCHW2\n
set $t2 = *(unsigned int*)($esp+8)
p/x $t2
x/20wx $t2-4
set $s2 = *(unsigned int*)($t2+0x10)
p/x $s2
x/80uh $s2+4
echo MSG2_END\n
echo G102_END\n
