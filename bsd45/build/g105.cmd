set confirm off
set height 0
set width 240
file /mnt/tmp/runtime_wks
break *0x08421a60 if *(unsigned int*)($esp+4) == 0x4d690d24
run /mnt/tmp/hello.exe
echo AT_INNER_DORUN\n
delete 1
break *0x08421ab3
commands
silent
echo A_AFTER_ENSURE\n
continue
end
break *0x08421ac4
commands
silent
echo A_AFTER_THREADPDOMAIN\n
continue
end
break *0x08421ade
commands
silent
echo A_AFTER_LISTLOCKHOLDER\n
continue
end
break *0x08421afb
commands
silent
echo A_AFTER_ISINITED\n
continue
end
break *0x08421b0e
commands
silent
echo A_AFTER_ISINITERROR\n
continue
end
break *0x08421ca9
commands
silent
echo A_NORMALPATH\n
continue
end
break *0x08421d46
commands
silent
echo A_BEFORE_ALLOCSTATICBOX\n
continue
end
break *0x08421d51
commands
silent
echo A_AFTER_ALLOCSTATICBOX\n
continue
end
break *0x08421daa
commands
silent
echo A_BEFORE_RUNCLASSINITEX\n
continue
end
break *0x08421daf
commands
silent
echo A_AFTER_RUNCLASSINITEX\n
continue
end
break *0x08322d8c
continue
echo AT_THROW\n
bt 8
echo G105_END\n
