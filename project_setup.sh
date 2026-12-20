#!/bin/bash
#create a new project quickly using a single command.
#directory = src - tests - docs 
#files = .gitignore - .README.md
###############
PROJECT=$1
###############
if [ -z "$PROJECT" ]
then
	echo "Please enter project name"
	exit 1
fi

mkdir -p "/$PROJECT"/{src,tests,docs}
touch "/$PROJECT"/.gitignore
touch "/$PROJECT"/.README.md

########################################
echo "Poject $PROJECT setup complete"
########################################
