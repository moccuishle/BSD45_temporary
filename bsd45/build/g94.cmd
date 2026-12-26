set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x0881dbe4
ignore 1 24
run /mnt/tmp/hello.exe
echo AT25\n
delete 1
break *0x084d2b78
commands
silent
echo P_AFTER_LOOKUP\n
continue
end
break *0x084d2b85
commands
silent
echo P_BEFORE_SET_TARGET\n
continue
end
break *0x084d2c02
commands
silent
echo P_AFTER_SET_TARGET\n
continue
end
break *0x084d2c0d
commands
silent
echo P_FALLTHROUGH\n
continue
end
break *0x084d2c48
commands
silent
echo P_AFTER_GETSLOTPTR\n
continue
end
break *0x084d2c52
commands
silent
echo P_BEFORE_SETSLOT\n
continue
end
break *0x084d2c62
commands
silent
echo P_AFTER_SETSLOT\n
continue
end
break *0x084d2c6c
commands
silent
echo P_METHODIMPL_CHK\n
continue
end
break *0x084d2d8a
commands
silent
echo P_RET\n
continue
end
break MessageBoxW
continue
echo G94_END\n
