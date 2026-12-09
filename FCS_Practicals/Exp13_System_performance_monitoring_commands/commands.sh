#!/bin/bash
# Experiment 13: System performance monitoring commands
# Student: Jatin Khurana | Roll No: 2610990500 | Chitkara University
# Reference commands: run them one by one in the terminal and take screenshots.

# Commands
sudo apt install htop sysstat -y
top -b -n 1 | head -n 12
htop
vmstat 2 3
iostat
free -h

