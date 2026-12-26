set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x80c2d68
commands
silent
echo HIT_CreateADUnloadStartEvent\n
continue
end
break *0x8632d00
commands
silent
echo HIT_CpuStoreBuffer_Init\n
continue
end
break *0x8497054
commands
silent
echo HIT_InitPinHandleTable\n
continue
end
break *0x80a9a30
commands
silent
echo HIT_LoadSystemAssemblies\n
continue
end
break *0x80b3a34
commands
silent
echo HIT_SetupSharedStatics\n
continue
end
break *0x853bb48
commands
silent
echo HIT_SafeHandle_Init\n
continue
end
run /mnt/tmp/hello.exe
echo G78_END\n
