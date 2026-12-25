set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
run /mnt/tmp/hello.exe
printf "STOPPED\n"
info registers
printf "H163=%x\n", *(unsigned*)0x895dedc
printf "H163_BOT=%x\n", *(unsigned*)(*(unsigned*)0x895dedc+0x17c)
printf "H163_BOUNDS=%x %x\n", *(unsigned*)(*(unsigned*)0x895dedc+0x70), *(unsigned*)(*(unsigned*)0x895dedc+0x74)
printf "H163_ID=%x\n", *(unsigned*)(*(unsigned*)0x895dedc+0x68)
x/8wx 0x895ded8
printf "TB400=%x\n", *(unsigned*)0x900a57c
