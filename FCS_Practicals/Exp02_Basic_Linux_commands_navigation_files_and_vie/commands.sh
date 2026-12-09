#!/bin/bash
# Experiment 2: Basic Linux commands: navigation, files and viewing
# Student: Jatin Khurana | Roll No: 2610990500 | Chitkara University
# Reference commands: run them one by one in the terminal and take screenshots.

# Commands
pwd
ls
ls -l
ls -a
ls -lh
mkdir lab2
cd lab2
echo "Name: Jatin Khurana" > student.txt
echo "Roll No: 2610990500" >> student.txt
echo "College: Chitkara University" >> student.txt
cat student.txt
cp student.txt backup.txt
mv backup.txt record.txt
ls
less student.txt
rm record.txt
ls
cd ..
whereis ls
which ls
whatis ls

