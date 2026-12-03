#!/bin/bash
CREATE_FILE='hostname'"22501013_phs_18".txt
echo > $CREATE_FILE 2>&1
echo "====== [18.PATH Conf check START] ======" >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1

if [ `echo $PATH | grep "\. :" | wc -l` -eq 0 ]
	then 
		echo "Path Conf check Result : GOOD" >> $CREATE_FILE 2>&1
	else
		echo "Path Conf check Reslut : BAD" >> $CREATE_FILE 2>&1
fi
echo "====== [END] ======" $CREATE_FILE 2>&1
cat ./$CREATE_FILE

