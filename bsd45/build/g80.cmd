set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x86cb474
commands
silent
echo HIT_GetInternalSystemDirectory\n
continue
end
break *0x80c60b4
commands
silent
echo HIT_LoadBaseSystemClasses\n
continue
end
break *0x80cc668
commands
silent
echo HIT_CreatePreallocatedExceptions\n
continue
end
break *0x80cc7b4
commands
silent
echo HIT_PreallocateSpecialObjects\n
continue
end
break *0x810f340
commands
silent
echo HIT_GetDomainAssembly\n
continue
end
break *0x82f58b0
commands
silent
echo HIT_EnsureLoadLevel\n
continue
end
run /mnt/tmp/hello.exe
echo G80_END\n
