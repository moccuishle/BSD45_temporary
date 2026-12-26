set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x0881dbe4
ignore 1 24
run /mnt/tmp/hello.exe
echo STOP25\n
x/8wx $esp
set $tgt = *(unsigned int*)($esp+20)
echo TARGET_ADDR\n
x/1wx $tgt
echo TARGET_CODE\n
x/60i $tgt
echo TARGET_STACK\n
bt 12
echo G82_END\n
