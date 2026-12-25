cd /mnt/tmp
rm -rf /tmp/.rotor-pal-*
/mnt/edg30/gdb-4.7.LBL/gdb/gdb -batch -x /mnt/tmp/$1 > /mnt/tmp/$1.out 2>&1 &
p=$!
sleep 45
kill -INT $p
wait $p
echo DBG_$(echo DONE)
