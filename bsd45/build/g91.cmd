set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x0881dbe4
ignore 1 24
run /mnt/tmp/hello.exe
echo AT25\n
delete 1
break *0x0841b6f0
commands
silent
echo HIT_GetILHeader\n
continue
end
break *0x08419c60
commands
silent
echo HIT_GetOrCreatePrecode\n
continue
end
break *0x0805a55c
commands
silent
echo HIT_ILDecoderCtor\n
continue
end
break *0x084d3548
commands
silent
echo HIT_MakeJitWorker\n
continue
end
break *0x083c390c
commands
silent
echo HIT_UnsafeJit\n
continue
end
break *0x0831194c
commands
silent
echo HIT_GetFCallImpl\n
continue
end
break *0x084d0ef4
commands
silent
echo HIT_MakeStubWorker\n
continue
end
break *0x084d0d8c
commands
silent
echo HIT_MakeSecurityWorker\n
continue
end
break *0x08311924
commands
silent
echo HIT_ReportMissingFCall\n
continue
end
break MessageBoxW
continue
echo G91_END\n
