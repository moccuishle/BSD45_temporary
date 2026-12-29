set confirm off
set height 0
set width 240
file /mnt/tmp/csc_wks
break *0x869a48c
commands
silent
set $p = *(unsigned int*)($esp+4)
printf "VN cDig=%d cch=%x pwr=%d dig=", *(int*)$p, *(int*)($p+12), *(int*)($p+20)
set $d = *(unsigned int*)($esp+8)
x/4bx $d
continue
end
run -nologo -out:/mnt/tmp/x.exe /mnt/edg30/s583_diag2.cs
echo G4_END\n
quit
