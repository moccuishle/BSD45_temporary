set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
break *0x0881dbe4
ignore 1 24
run /mnt/tmp/hello.exe
echo AT25\n
delete 1
break *0x084d2d8a
commands
silent
echo K_DBP_RET\n
continue
end
break *0x4d647430
commands
silent
echo K_JIT430\n
continue
end
break *0x083b1c8c
commands
silent
echo K_ChkCast\n
continue
end
break *0x08820cf8
commands
silent
echo K_LDFLD_I1\n
continue
end
break *0x08820f18
commands
silent
echo K_LDFLD_REF\n
continue
end
break *0x08689435
commands
silent
echo K_MonExit\n
continue
end
break *0x4d6474db
commands
silent
echo K_EPILOG\n
continue
end
break *0x4d63f0ef
commands
silent
echo K_CALLER_RET\n
continue
end
break MessageBoxW
continue
echo G96_END\n
