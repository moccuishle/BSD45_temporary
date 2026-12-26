set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x08322dac
commands
silent
echo THROW_KIND\n
p/x *(unsigned int*)($esp+4)
continue
end
break *0x08322d8c
commands
silent
echo THROW_OBJ\n
p/x *(unsigned int*)($esp+4)
continue
end
break *0x0832518c
run /mnt/tmp/hello.exe
echo AT_DCHW\n
echo AT_DCHW\n
p/x *(unsigned int*)($esp+4)
set $th = *(unsigned int*)($esp+8)
p/x $th
x/16wx $th-4
echo G101_END\n
