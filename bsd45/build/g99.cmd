set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x0881dbe8
ignore 1 24
run /mnt/tmp/hello.exe
echo AT25\n
delete 1
break *0x08689448
continue
echo THREAD_PTR\n
x/8wx $esi
x/2wx $ecx-4
break *0x083bd778
continue
echo ACTION_RET\n
x/1wx $eax
break *0x083b808e
continue
echo NONE_PATH\n
continue
echo G99_END\n
