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
echo G70_STOP\n
bt 25
info registers
x/16i $pc-12
x/24wx $esp
echo G70_END\n
