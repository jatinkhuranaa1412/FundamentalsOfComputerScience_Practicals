#!/bin/bash
# Experiment 3: Directory-oriented commands
# Student: Jatin Khurana | Roll No: 2610990500 | Chitkara University
# Reference commands: run them one by one in the terminal and take screenshots.

# Commands
mkdir lab3 && cd lab3
pwd
mkdir -v cse_lab
mkdir -pv cse_lab/sem1/fcs/exp3
ls -R cse_lab
cd cse_lab/sem1
pwd
cd ../..
rmdir cse_lab
rmdir -pv cse_lab/sem1/fcs/exp3
cd ~

