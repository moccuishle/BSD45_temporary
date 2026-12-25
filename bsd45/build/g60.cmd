set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 4
printf "CELL\n"
x/32wx 0x4d69c440
printf "MT\n"
x/48wx 0x4d69c148
printf "MD\n"
x/32wx 0x4d69c070
printf "FIELD\n"
x/16wx 0x4d69c038
x/16wx 0x4d69c020
