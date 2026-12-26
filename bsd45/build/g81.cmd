set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x080a9a30
commands
silent
echo HIT_LoadSystemAssemblies\n
continue
end
break *0x080b3a34
commands
silent
echo HIT_SetupSharedStatics\n
continue
end
break *0x0853bb48
commands
silent
echo HIT_SafeHandle_Init\n
continue
end
break *0x081813f0
commands
silent
echo HIT_ExecuteEXE\n
continue
end
break *0x080c64c0
commands
silent
echo HIT_ExecuteMainMethod\n
continue
end
break *0x081c59c0
commands
silent
echo HIT_RunMain\n
continue
end
break *0x083c390c
commands
silent
echo HIT_UnsafeJitFunction\n
continue
end
break *0x0887b8dc
commands
silent
echo HIT_FJitCompileMethod\n
continue
end
break *0x0881dbe4
commands
silent
echo HIT_CallDescrWorker\n
continue
end
break *0x080c8948
commands
silent
echo HIT_ActivateApplication\n
continue
end
run /mnt/tmp/hello.exe
echo G81_END\n
