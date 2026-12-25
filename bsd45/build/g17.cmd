set height 0
set width 200
file /mnt/tmp/runtime_wks
break __abort_execution
break *0x84ef890
run /mnt/tmp/hello.exe
printf "HELPER\n"
x/4wx $esp
set $gc = *(unsigned*)($esp+4)
x/4wx $gc
delete 2
break *0x881db5c
continue
printf "CDW\n"
x/8wx $esp
set $ar = *(unsigned*)($esp+12)
x/4wx $ar
set $tgt = *(unsigned*)($esp+20)
x/8i $tgt
break *$tgt
continue
printf "PRECODE\n"
info registers
x/8wx $esp
x/24wx $ecx
x/48i 0x9009a0c
continue
printf "STOPPED\n"
bt 10
frame 0
info registers
