#!/bin/bash
#write a program that take a backup from home directory of your user after each timen  user logged out :)
mkdir -p "$HOME/Backuplogout"
BACKUP_OUT="$HOME/Backuplogout/`date +%Y-%m-%d-%H-%M-%S`.tar.gz" 
tar -zcvf "$BACKUP_OUT" --exclude="$HOME/Backuplogout" "$HOME" 
#add script end of each user's .bash_logout directory
