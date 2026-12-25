set height 0
set width 200
set confirm off
file /mnt/tmp/runtime_wks
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 16
printf "REC9F08\n"
x/16wx 0xbfbf9f08
printf "AROUND9E80\n"
x/64wx 0xbfbf9e80
printf "AROUND9F80\n"
x/64wx 0xbfbf9f80
