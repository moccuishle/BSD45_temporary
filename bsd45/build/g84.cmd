set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x0881dbe4
ignore 1 24
run /mnt/tmp/hello.exe
echo AT25\n
delete 1
break *0x4d63f0ce
commands
silent
echo HIT_AFTER_CHKCAST\n
continue
end
break *0x4d63f0ed
commands
silent
echo HIT_PRE_CALL2\n
continue
end
break *0x4d5f2fac
commands
silent
echo HIT_CALL2_TARGET\n
continue
end
break *0x4d63f0ef
commands
silent
echo HIT_AFTER_CALL2\n
continue
end
break *0x4d63f0fb
commands
silent
echo HIT_TARGET_RET\n
continue
end
break *0x08189abc
commands
silent
echo HIT_CDW_RET\n
continue
end
break MessageBoxW
break exit
continue
echo STOP2\n
bt 20
info registers
x/12i $pc
echo G84_END\n
