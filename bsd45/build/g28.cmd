set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
break *0x0834dee4
commands
silent
set $pf = *(unsigned*)($esp+4)
printf "SG ptr=%x vptr=%x\n", $pf, *(unsigned*)$pf
continue
end
break *0x085bcc64
commands
silent
printf "GSFAIL\n"
info registers
bt 10
set $cf = $ebx
x/48wx $cf
continue
end
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 20
info registers
