#!/bin/bash

CREATE_FILE="22501013_phs_17".txt

echo > $CREATE_FILE 2>&1
> homeconf.txt

echo "===== [17. home directory configuration check START] =====" >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1

HOMEDIRS=`cat /etc/passwd | grep -v "^#" | awk -F":" 'length($6) > 0 && $7 !~ /nologin|false/ {print $6}' | sort -u`

FILES=".profile .cshrc .kshrc .login .bash_profile .bashrc .bash_login .exrc .netrc .history .sh_history .bash_history .dtprofile"

for dir in $HOMEDIRS
do
    for file in $FILES
    do
        if [ -f $dir/$file ]
        then
            ls -alL $dir/$file >> $CREATE_FILE 2>&1
        fi
    done
done

echo " " >> $CREATE_FILE 2>&1

for dir in $HOMEDIRS
do
    for file in $FILES
    do
        if [ -f $dir/$file ]
        then
            if [ `ls -alL $dir/$file | awk '{print $1}' | grep '.....--.--' | wc -l` -eq 1 ]
            then
                echo "Home Configuration Check Result : GOOD" >> homeconf.txt
            else
                echo "Home Configuration Check Result : BAD ($dir/$file)" >> homeconf.txt
            fi
        else
            echo "Home Configuration Check Result : GOOD" >> homeconf.txt
        fi
    done
done

echo "===== [FINAL RESULT] =====" >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1

if [ `cat homeconf.txt | grep "BAD" | wc -l` -eq 0 ]
then
    echo "Home Configuration Check Result : GOOD" >> $CREATE_FILE 2>&1
else
    echo "Home Configuration Check Result : BAD" >> $CREATE_FILE 2>&1
fi

cat ./homeconf.txt
rm -rf homeconf.txt

echo " " >> $CREATE_FILE 2>&1
echo "===== [FINAL END] =====" >> $CREATE_FILE 2>&1

cat ./$CREATE_FILE
