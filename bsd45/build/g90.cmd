set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x0881dbe4
ignore 1 24
run /mnt/tmp/hello.exe
echo AT25\n
delete 1
break *0x084d1144
commands
silent
echo HIT_PreStubWorker\n
continue
end
break *0x084d2e5e
commands
silent
echo HIT_DoPrestub\n
continue
end
break *0x08421204
commands
silent
echo HIT_CheckRCI\n
continue
end
break *0x08421a60
commands
silent
echo HIT_DoRunRCI\n
continue
end
break *0x084224cc
commands
silent
echo HIT_RunRCIEx\n
continue
end
break *0x08422cb0
commands
silent
echo HIT_RunRCIWorker\n
continue
end
break *0x083c390c
commands
silent
echo HIT_UnsafeJit\n
continue
end
break MessageBoxW
continue
echo G90_END\n
