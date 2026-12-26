set confirm off
set height 0
set width 240
file /mnt/tmp/runtime_wks
handle SIGSEGV stop print
run /mnt/tmp/hello.exe
echo CRASH_110\n
info registers
x/24xb $eip-12
x/i $eip
set $ret = *(unsigned int*)$esp
p/x $ret
x/64xb $ret-32
x/16i $ret-32
x/24wx $esp
echo G110_END\n
