#!/bin/bash
CREATE_FILE="22501013_phs_15".txt

echo > $CREATE_FILE 2>&1

echo "====== 15. issue permission check START ======" >> $CREATE_FILE 2>&1
if [ -f /etc/issue ]
	then 
		ls -alL /etc/issue >> $CREATE_FILE 2>&1
echo "====== [Result] ======" >> $CREATE_FILE 2>&1

if [ `ls -alL /etc/issue | awk '{print $1}' | grep '.....--.--' | wc -l` -eq 1 ]
	then 
		echo "issue permission Check Result : GOOD" >> $CREATE_FILE 2>&1
	else
		echo "issue permission Check Result : BAD" >> $CREATE_FILE 2>&1
fi

echo "====== [issue permission check END] ======" >> $CREATE_FILE 2>&1

cat ./$CREATE_FILE

	else
		echo "/etc/issue file not found" >> $CREATE_FILE 2>&1
fi
