#!/bin/bash
CREATE_FILE="22501013_phs_14".txt

echo > $CREATE_FILE 2>&1

echo "====== 14.hosts permission check START ======" >> $CREATE_FILE 2>&1

if [ -f /etc/hosts ]
	then
		ls -alL /etc/hosts >> $CREATE_FILE 2>&1
echo "====== [Result] ======" >> $CREATE_FILE 2>&1

if [ `ls -alL /etc/hosts | awk '{print $1}' | grep '...-.--.--' | wc -l` -eq 1 ]
	then 
		echo "hosts permission Check Result : GOOD" >> $CREATE_FILE 2>&1
	else
		echo "hosts permission Check Result : BAD" >> $CREATE_FILE 2>&1
fi

echo "====== [hosts permission check END] ======" >> $CREATE_FILE 2>&1

cat ./$CREATE_FILE

	else
		echo "/etc/hosts file not found" >> $CREATE_FILE 2>&1
fi
