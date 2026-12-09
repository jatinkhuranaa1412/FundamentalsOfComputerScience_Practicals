#!/bin/bash
# Experiment 8: Command-line file management, navigation, viewing and help
# Student: Jatin Khurana | Roll No: 2610990500 | Chitkara University
# Reference commands: run them one by one in the terminal and take screenshots.

# Commands
mkdir lab8 && cd lab8
printf "Jatin Khurana,2610990500,Chitkara University\n" > students.txt
printf "Rohan Sharma,2610990501,Chitkara University\n" >> students.txt
printf "Simran Kaur,2610990502,Chitkara University\n" >> students.txt
printf "Karan Mehta,2610990503,Chitkara University\n" >> students.txt
printf "Priya Verma,2610990504,Chitkara University\n" >> students.txt
cat -n students.txt
head -n 2 students.txt
tail -n 2 students.txt
wc students.txt
grep "Simran" students.txt
grep -c "Chitkara" students.txt
find ~ -name "students.txt"
cp students.txt students_bak.txt
ls -l
rm -i students_bak.txt
help cd
cp --help | head -n 3
man -f cp

