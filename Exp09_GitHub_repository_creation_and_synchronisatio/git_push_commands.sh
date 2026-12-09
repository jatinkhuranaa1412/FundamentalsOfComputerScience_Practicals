#!/bin/bash
# Experiment 9: GitHub repository creation and synchronisation
# Student: Jatin Khurana | Roll No: 2610990500 | Chitkara University
# Reference commands: run them one by one in the terminal and take screenshots.

# Commands
cd ~/fcs-lab
git remote add origin https://github.com/Jatin-Khurana/fcs-lab.git
git remote -v
git push -u origin main
echo "Lab 9: GitHub synchronisation" >> README.md
git commit -am "Update README"
git push
git pull
git status -sb

