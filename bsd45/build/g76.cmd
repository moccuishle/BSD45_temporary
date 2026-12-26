set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x836b6dc
commands
silent
echo HIT_InitFusion\n
continue
end
break *0x81828dc
commands
silent
echo HIT_InitDebugStore\n
continue
end
break *0x85da724
commands
silent
echo HIT_InitThreadManager\n
continue
end
break *0x85d9764
commands
silent
echo HIT_SetupThread\n
continue
end
break *0x867efb4
commands
silent
echo HIT_InitJITHelpers1\n
continue
end
break *0x83bca68
commands
silent
echo HIT_InitJITHelpers2\n
continue
end
break *0x85cebc8
commands
silent
echo HIT_SyncBlockCache_Start\n
continue
end
break *0x81e8860
commands
silent
echo HIT_ExecutionManager_Init\n
continue
end
break *0x86a6088
commands
silent
echo HIT_InitializeNLS\n
continue
end
run /mnt/tmp/hello.exe
echo G76_END\n
