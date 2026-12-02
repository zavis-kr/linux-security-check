#!/bin/bash
CREATE_FILE=`hostname`"22501013_phs_19".txt
echo > $CREATE_FILE 2>&1
echo "====== [Session Time Out check START] ======" >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1
if [ -f /etc/profile ]
	then 
	     cat /etc/profile | grep -i "TMOUT" | grep "=" >> $CREATE_FILE 2>&1

echo "====[FINAL RESULT] ====" >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1 
	     if [ `cat /etc/profile | grep -v "#" | grep 'TMOUT.*[0-9]' | wc -l` -eq 1 ]
	 	then 
		    echo "Session Time Out Check Result : GOOD" >> $CREATE_FILE 2>&1
		else
		    echo "Session Time Out Check Result : BAD" >> $CREATE_FILE 2>&1
	fi
else
	echo "/etc/profile not found" >> $CREATE_FILE 2>&1
	echo "Session Time Out Check Result : BAD" >> $CREATE_FILE 2>&1
fi
echo " " >> $CREATE_FILE 2>&1
echo "====[FINAL END]===" >> $CREATE_FILE 2>&1
cat ./$CREATE_FILE	
echo " " >> $CREATE_FILE 2>&1
