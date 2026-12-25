set height 0
set width 200
file /mnt/tmp/runtime_wks
break __abort_execution
break _ExecuteCodeWithGuaranteedCleanupHelper__FP8ECWGC_GC
run /mnt/tmp/hello.exe
printf "HELPER\n"
bt 4
x/8wx $esp
set $gc = *(unsigned*)($esp+4)
x/4wx $gc
x/8wx 0x4917fe94
delete 2
break _CallDescrWorker
continue
printf "CDW\n"
x/8wx $esp
set $ar = *(unsigned*)($esp+12)
x/4wx $ar
set $tgt = *(unsigned*)($esp+20)
printf "TGT\n"
x/16i $tgt
continue
printf "STOPPED\n"
bt 8
frame 0
info registers
