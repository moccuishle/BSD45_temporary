set height 0
set width 200
file /mnt/tmp/runtime_wks
break __abort_execution
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 8
printf "CALLEE2\n"
x/80i 0x4d63e5c0
printf "PRESTUB\n"
x/48i 0x9009a0c
