set height 0
set width 200
file /mnt/tmp/runtime_wks
break __abort_execution
run /mnt/tmp/hello.exe
printf "STOPPED\n"
bt 30
info registers
x/24wx $esp
printf "CODE_AROUND_RA\n"
x/12i 0x0808d940
printf "G69_END\n"
