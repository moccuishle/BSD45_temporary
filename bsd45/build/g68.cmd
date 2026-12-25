set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
break *0x0881df5e
break *0x0881df91
break *0x0881dfac
run /mnt/tmp/hello.exe
printf "STOP1\n"
info registers
printf "STK1\n"
x/20wx $esp
continue
printf "STOP2\n"
info registers
printf "STK2\n"
x/28wx $esp
continue
printf "STOP3\n"
info registers
printf "STK3\n"
x/28wx $esp
printf "TGT\n"
x/8i $eax
continue
printf "STOP4\n"
info registers
printf "STK4\n"
x/32wx $esp
bt 8
