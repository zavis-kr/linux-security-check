#!/bin/bash
CREATE_FILE="22501013_phs_11".txt
echo > $CREATE_FILE 2>&1
echo "=====11.xinetd.conf Check Start=====" >> $CREATE_FILE 2>&1

if [ -f /etc/xinetd.conf ]
	then 
		ls -alL /etc/xinetd.conf >> $CREATE_FILE 2>&1
echo "---------------[Result]---------------" >> $CREATE_FILE 2>&1
if [ `ls -alL /etc/xinetd.conf | awk '{print $1}' | grep '...-------' | wc -l` -eq 1 ]
	then
		echo "xinetd.conf Check Result : GOOD" >> $CREATE_FILE 2>&1
	else
		echo "xinetd.conf Check Result : BAD" >> $CREATE_FILE 2>&1
fi
echo "---------------[END]---------------" >> $CREATE_FILE 2>&1
cat ./$CREATE_FILE
	else
		echo "xinetd.conf File not found" >> $CREATE_FILE 2>&1
fi
