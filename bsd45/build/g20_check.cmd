set height 0
set width 200
file /mnt/tmp/runtime_wks
break __abort_execution
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 8
printf "ARGSARRAY\n"
x/24wx 0xbfbf55e4
printf "JITCODE\n"
x/150i 0x4d63e298
printf "STK\n"
x/40wx 0xbfbf51c0
