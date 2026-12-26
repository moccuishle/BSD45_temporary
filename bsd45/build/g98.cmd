set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x0881dbe8
ignore 1 24
run /mnt/tmp/hello.exe
echo AT25\n
delete 1
break *0x0868943c
commands
silent
echo MONEXIT_OBJ\n
x/4wx $ecx-4
continue
end
break *0x083b7c0c
commands
silent
echo MONEXIT_PORTABLE\n
x/4wx $esp
continue
end
break *0x085d1d34
commands
silent
echo LEAVE_OBJ_MONITOR\n
continue
end
break *0x083b8c50
commands
silent
echo MON_SIGNAL\n
continue
end
continue
echo G98_AFTER_RUN\n
