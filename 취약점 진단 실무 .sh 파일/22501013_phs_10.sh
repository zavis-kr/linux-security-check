#!/bin/bash
CREATE_FILE="22501013_phs_10".txt
echo > $CREATE_FILE 2>&1
echo "=====10.SetUID, SetGID Check Start=====" >> $CREATE_FILE 2>&1
echo >> $CREATE_FILE 2>&1
FILES="/sbin/dump /usr/bin/lpq-lpd /usr/bin/newgrp /sbin/restore /usr/bin/lpr /usr/sbin/lpc /sbin/unix_chkpwd /usr/sbin /lcp-lpd /usr/bin/at /usr/bin/lprm /sur/sbin/traceroute /usr/bin/lpq /usr/bin/lprm-lpd"

for check_file in $FILES
do
	if [ -f $check_file ]
	then 
		if [ `ls -alL $check_file | awk '{print $1}' | grep -i 's' | wc -l` -gt 0 ]
		then 
		 ls -alL $chck_file |awk '{print $1}' | grep -i 's' >> set.txt
		 ls -alL $check_file >> $CREATE_FILE
echo "----------[Result]----------" >> $CREATE_FILE 2>&1
if [ `cat set.txt | awk '{print $1}' | grep -i 's' | wc -l` -gt 0 ]
	then 
	    echo "SetUID Check Result : BAD" >> $CREATE_FILE 2>&1
	else
	    echo "SetUID Check Rusult : GOOD" >> $CREATE_FILE 2>&1
fi
echo "----------[END}----------" >> $CREATE_FILE 2>&1
rm -rf ./set.txt
cat ./$CREATE_FILE
		else
		 echo " " >> set.txt
		fi
	fi
done

