#!/bin/bash
git status

read -p "Tęsti? (t/n): " ats

if [ "$ats" != "t" ]; then
	echo "Nutraukta."
	exit 1
fi

msg="$1"

if [ -z "$msg" ]; then
	read -p "Commit žinutė: " msg
fi

git add .
git commit -m "$msg"
git push
