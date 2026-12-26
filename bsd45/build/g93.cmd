set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x0881dbe4
ignore 1 24
run /mnt/tmp/hello.exe
echo AT25\n
delete 1
break *0x084d2a78
commands
silent
echo H_DoBackpatch\n
continue
end
break *0x0841a714
commands
silent
echo H_GetDomain\n
continue
end
break *0x083494bc
commands
silent
echo H_GetDefaultType\n
continue
end
break *0x08348bdc
commands
silent
echo H_Lookup\n
continue
end
break *0x0841d898
commands
silent
echo H_GetTempEntry\n
continue
end
break *0x08424598
commands
silent
echo H_GetRestoredSlot\n
continue
end
break *0x08424478
commands
silent
echo H_GetSlotPtr\n
continue
end
break *0x084d09b8
commands
silent
echo H_SetTargetInterlocked\n
continue
end
break *0x084244d0
commands
silent
echo H_SetSlot_Log\n
continue
end
break *0x08580fe8
commands
silent
echo H_CheckCASOff\n
continue
end
break MessageBoxW
continue
echo G93_END\n
