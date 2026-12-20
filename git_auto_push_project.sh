#!/bin/bash 
#Git Automation
if [ -z $1 ]
then
	echo "Please enter a commit message"
	exit 1
fi

git add .
git commit -m "$1"
git push 
