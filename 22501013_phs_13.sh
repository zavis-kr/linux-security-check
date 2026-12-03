#!/bin/bash
CREATE_FILE="22501013_phs_13".txt

echo > $CREATE_FILE 2>&1
echo "======13. profile permission check START ======" >> $CREATE_FILE 2>&1

if [ -f /etc/profile ]
	then 
		ls -alL /etc/profile >> $CREATE_FILE 2>&1
echo "====== [Result] ======" >> $CREATE_FILE 2>&1

if [ `ls -alL /etc/profile | awk '{print $1}' | grep '...-.--.--' | wc -l` -eq 1 ]
	then 
		echo "profile permission Check Result : GOOD" >> $CREATE_FILE
	else
		echo "profile permission Check Result : BAD" >> $CREATE_FILE 2>&1
fi
echo "====== [profile permission check END] ======" >> $CREATE_FILE 2>&1

cat ./$CREATE_FILE

	else
		echo "/etc/profile not found" >> $CREATE_FILE 2>&1
fi
