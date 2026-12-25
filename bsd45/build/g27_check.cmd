set height 0
set width 200
file /mnt/tmp/runtime_wks
break __abort_execution
set $n = 0
break *0x0881db78
commands
silent
set $n = $n + 1
printf "CDW %d tgt=%x edx=%x ecx=%x\n", $n, *(unsigned*)($esp+20), *(unsigned*)*(unsigned*)($esp+12), *(unsigned*)(*(unsigned*)($esp+12)+4)
if $n != 17
continue
end
end
run /mnt/tmp/hello.exe
printf "HIT17\n"
bt 20
info registers
x/24wx $esp
set $ar = *(unsigned*)($esp+12)
x/4wx $ar
printf "JITCODE\n"
x/260i 0x4d5fa340
