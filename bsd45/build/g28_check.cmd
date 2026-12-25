set height 0
set width 200
file /mnt/tmp/runtime_wks
break __abort_execution
break *0x0881db78
condition 2 *(unsigned*)($esp+20) == 0x4d5fa340
run /mnt/tmp/hello.exe
printf "HIT17\n"
bt 20
info registers
x/24wx $esp
set $ar = *(unsigned*)($esp+12)
x/4wx $ar
printf "JITCODE\n"
x/260i 0x4d5fa340
