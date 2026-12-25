set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
break *0x4d6b27c0
run /mnt/tmp/hello.exe
printf "AT27C0\n"
info registers
printf "STACKESP\n"
x/20wx $esp
printf "STUBBYTES\n"
x/12i 0x490a5012
printf "RESOLVER\n"
x/8i 0x0864ad40
printf "CONTINUE\n"
continue
printf "AFTERCONT\n"
info registers
printf "STACKESP2\n"
x/20wx $esp
