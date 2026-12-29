#!/bin/sh
export PATH=/usr/bin:/bin:$PATH
cd /mnt/tmp
/mnt/edg30/cfe -D__signed=signed -D__inline=inline -DPLATFORM_UNIX -D_X86_ -DUNICODE -D_UNICODE -D_GNU_SOURCE -DHAVE_CONFIG_H --instantiate=used --variadic_macros --no_wchar_t_keyword -p --gen_c_file_name=/mnt/tmp/probe.int.c /mnt/edg30/s583_probe.cpp > /mnt/tmp/probe.cfe.log 2>&1
echo CFE_RC=$?
sed -n '/dblPower10/,+3p' /mnt/tmp/probe.int.c
/usr/bin/gcc -O -I/mnt/edg30/c89inc -c /mnt/tmp/probe.int.c -o /mnt/tmp/probe.o
echo GCC_RC=$?
sed -n '/dblPower10/,+12p' /mnt/tmp/probe.int.c
echo S583T12_DONE
