#!/bin/bash
CREATE_FILE="22501013_phs_09".txt
echo > $CREATE_FILE 2>&1
echo "=========09.UMASK Check Start=========" >> $CREATE_FILE 2>&1
echo >> $CREATE_FILE 2>&1
echo "/etc/profile File Check " >> $CREATE_FILE 2>&1
if [ -f /etc/profile ]
	then 
		cat /etc/profile | grep -i umask >> $CREATE_FILE 2>&1
echo "-----------[Result]----------" >> $CREATE_FILE 2>&1
if [ `cat /etc/profile | grep -i "umask" | grep -v "#" | awk -F"0" '$2 >= "22"' | wc -l` -gt 0 ]
	then 
		echo "UMASK Check Result : GOOD" >> $CREATE_FILE
	else 
		echo "UMASK Check Result : BAD" >> $CREATE_FILE
fi
echo "----------[END]----------" >> $CREATE_FILE 2>&1
cat ./$CREATE_FILE
	else 
		echo "/etc/profile File not found" >> $CREATE_FILE 2>&1
fi
