set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
run /mnt/tmp/hello.exe
printf "STOPPED\n"
info registers
printf "HINT163=%x FLUSH=%x KEY=%x\n", *(unsigned*)0x895deec, *(unsigned*)0x895bcc0, *(unsigned*)0x895c0e0
printf "DUMMY\n"
x/4wx 0x8954bd4
x/4wx 0x8954cd4
printf "T400\n"
x/4wx 0x900a470
x/4wx 0x900a570
printf "T5D0\n"
x/8wx 0x900a5d0
x/4wx 0x900a640
x/4wx 0x900a740
