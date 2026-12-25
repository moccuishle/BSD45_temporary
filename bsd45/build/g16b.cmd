set height 0
set width 200
file /mnt/tmp/runtime_wks
break __abort_execution
break *0x84ef890
run /mnt/tmp/hello.exe
printf "HELPER\n"
bt 4
x/4wx $esp
set $gc = *(unsigned*)($esp+4)
x/4wx $gc
break *0x4d5f33c0
break *0x4d63f2d8
continue
printf "PRECODE\n"
info registers
x/8wx $esp
set $del = $ecx
x/12wx $del
printf "STUBCODE\n"
x/40i 0x9009a0c
continue
printf "TARGET\n"
info registers
x/8wx $edx
x/24i $pc
continue
printf "STOPPED\n"
bt 10
frame 0
info registers
