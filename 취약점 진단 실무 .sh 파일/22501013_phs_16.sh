#!/bin/bash
CREATE_FILE="22501013_phs_16".txt
echo > $CREATE_FILE 2>&1
echo "===== 16.home directory permission check START =====" >> $CREATE_FILE 2>&1
echo  " " >> $CREATE_FILE 2>&1
HOMEDIRS=`cat /etc/passwd | awk -F":" 'length($6) > 0 {print $6}' | sort -u | grep -v "#" | grep -v "/tmp" | grep -v "uucppublic" | uniq` 

for dir in $HOMEDIRS
do

	ls -dal $dir | grep '\d.........' >> $CREATE_FILE 2>&1
done
echo " " >> $CREATE_FILE 2>&1
echo " " > home.txt
echo "----------[HOME DIR RESULT START]----------" >> home.txt 2>&1
for dir in $HOMEDIRS
do
	if [ -d $dir  ]
	then 
	   if [ `ls -dal $dir |awk '{print $1}' | grep ".....--.--" | wc -l` -eq 1]
		then echo "Home Directory permission Check Result : GOOD" >> home.txt
		else echo "Home Directory permission Check Result : BAD" >> home.txt
	   fi
echo "====== [FINAL RESULT] ======" $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1
if [ `cat home.txt | grep "BAD" | wc -l` -eq 0 ]
	then 
	   echo "Home Directory permission Check Result : GOOD" >> $CREATE_FILE 2>&1
	   echo "Home Directory permission Check Result : BAD" >> $CREATE_FILE 2>&1
fi
cat ./home.txt
rm -rf home.txt
echo " " >> $CREATE_FILE 2>&1
echo "====== [FINAL END] ======" >> $CREATE_FILE 2>&1
cat ./$CREATE_FILE

	else
		echo "Home Directory permission Check Result : GOOD" >> home.txt
fi
done
echo " " >> home.txt 2>&1
echo "------------[HOME DIR RESULT END]------------" >> home.txt 2>&1
