#!/bin/bash
# Experiment 7: Version control and basic Git operations
# Student: Jatin Khurana | Roll No: 2610990500 | Chitkara University
# Reference commands: run them one by one in the terminal and take screenshots.

# Commands
git config --global user.name "Jatin Khurana"
git config --global user.email "jatin0500.becse26@chitkara.edu.in"
git init -b main fcs-lab
cd fcs-lab
echo "# FCS Lab - Jatin Khurana (2610990500)" > README.md
git status
git add README.md
git commit -m "Initial commit"
cat > hello.c << 'EOF'
#include <stdio.h>

int main(void) {
    printf("Chitkara University\n");
    return 0;
}
EOF
git add hello.c
git commit -m "Add Hello program"
git log --oneline
git log --pretty=format:"%h | %an | %ad | %s" --date=short

