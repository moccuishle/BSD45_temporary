set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x0881dbe4
ignore 1 24
run /mnt/tmp/hello.exe
echo AT25\n
delete 1
x/6wx $esp
set $tgt = *(unsigned int*)($esp+20)
echo TGTPRINT\n
x/1wx $tgt
break *0x08189abc
break *0x83b1c8c
break MessageBoxW
continue
echo STOP_AFTER25\n
bt 20
info registers
x/12i $pc
echo G83_END\n
