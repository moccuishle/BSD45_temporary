set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
x/32i 0x8181150
x/8wx 0x8181160
x/s *(char **)($esp)
echo G73_END\n
