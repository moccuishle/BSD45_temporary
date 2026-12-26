set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x0881dbe4
ignore 1 24
run /mnt/tmp/hello.exe
echo AT25\n
delete 1
break *0x0841baf4
commands
silent
echo H_IsPointing\n
continue
end
break *0x084d2a78
commands
silent
echo H_DoBackpatch\n
continue
end
break *0x084d2560
commands
silent
echo H_IsRemoting\n
continue
end
break *0x08580fe8
commands
silent
echo H_CheckCASOff\n
continue
end
break *0x084d29b8
commands
silent
echo H_PrestubMaySec\n
continue
end
break *0x0841b5e4
commands
silent
echo H_IsUnboxing\n
continue
end
break *0x084d1078
commands
silent
echo H_MakeUnboxing\n
continue
end
break *0x084d4cb4
commands
silent
echo H_Classif\n
continue
end
break *0x084d6604
commands
silent
echo H_84d6604\n
continue
end
break *0x084d21a8
commands
silent
echo H_84d21a8\n
continue
end
break *0x0841b814
commands
silent
echo H_GetModule\n
continue
end
break *0x0841b6f0
commands
silent
echo H_GetILHeader\n
continue
end
break *0x084d0ef4
commands
silent
echo H_MakeStub\n
continue
end
break *0x084d0d8c
commands
silent
echo H_MakeSecurity\n
continue
end
break *0x084d3548
commands
silent
echo H_MakeJitWorker\n
continue
end
break *0x083c390c
commands
silent
echo H_UnsafeJit\n
continue
end
break *0x0831194c
commands
silent
echo H_GetFCallImpl\n
continue
end
break MessageBoxW
continue
echo G92_END\n
