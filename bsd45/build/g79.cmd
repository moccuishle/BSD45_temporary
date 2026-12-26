set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break MessageBoxW
break exit
break _exit
break abort
break __abort_execution
run /mnt/tmp/hello.exe
echo G79_STOP\n
bt 30
info registers
x/8i $pc
echo G79_END\n
