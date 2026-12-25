set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 8
info registers
printf "TB=%x\n", *(unsigned*)(0x0900a400+0x17c)
printf "REC9C44\n"
x/8wx 0xbfbf9c44
printf "STACK9B00\n"
x/32wx 0xbfbf9b00
printf "STACK9780\n"
x/64wx 0xbfbf9780
printf "BADPTR\n"
x/8wx 0x0995c8b8
