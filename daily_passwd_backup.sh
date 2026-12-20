#!/bin/bash
#write a program that saves the first and third filed of the /etc/passwd file every day in a file with the same date and does not hold it for more than two days.
mkdir -p ~/Backup
BACKUP_FILE="$HOME/Backup/`date +%Y-%m-%d`"
touch "$BACKUP_FILE"
cut -d ':' -f 1,3 /etc/passwd | tee -a "$BACKUP_FILE"
find ~/Backup -name "????-??-??" -type f -mtime +2 -delete
