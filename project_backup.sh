#!/bin/bash
#Project Backup script
read -p "Please enter the path of your project: " Project
if [ -z "$Project" ]
then
	echo "Please enter the Pathhhhh!"
	exit 1
fi
if [ ! -d "$Project" ]
then
	echo "Directory does not exist!"
	exit 1
fi
BACKUP_DIR="$HOME/Backup/`date +%Y-%m-%d-%H-%M-%S`"
mkdir -p "$BACKUP_DIR"

IMPORTANT_ITEMS=("src" "tests" "docs" "config" "README.md")
touch /tmp/backup-list

for ITEM in $IMPORTANT_ITEMS
do
	if [ -e "$Project/$ITEM" ]
	then
		echo "$ITEM" >> /tmp/backup_list
	fi
done
if [ ! -s /tmp/backup_list ]
then
	echo "No important files found!"
	rm /tmp/backup_list
	exit 1
fi

tar -zcf "$HOME/Backup/Project_$(date +%Y-%m-%d-%H-%M-%S).tar.gz" -C "$Project" $IMPORTANT_ITEMS

if [ $? -eq 0 ]
then
	echo "Backup completed successfully!"
else
	echo "Backup faild!"
	exit 1
fi

rm /tmp/backup_list
