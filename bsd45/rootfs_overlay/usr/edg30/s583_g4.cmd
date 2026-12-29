set confirm off
set height 0
set width 240
file /mnt/tmp/runtime_wks
run /mnt/tmp/s583test.exe
echo ===CAUGHT===\n
info registers
echo ===BT===\n
bt
echo ===STACK===\n
x/40wx $esp
echo ===CODE===\n
x/20i $eip-24
quit
