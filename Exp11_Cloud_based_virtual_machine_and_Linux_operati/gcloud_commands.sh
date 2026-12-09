#!/bin/bash
# Experiment 11: Cloud-based virtual machine and Linux operations
# Student: Jatin Khurana | Roll No: 2610990500 | Chitkara University
# Reference commands: run them one by one in the terminal and take screenshots.

# Create the instance using the gcloud CLI (equivalent to the console)
gcloud compute instances create fcs-vm-jatin \
    --zone=asia-south1-a --machine-type=e2-micro \
    --image-family=ubuntu-2404-lts-amd64 \
    --image-project=ubuntu-os-cloud
gcloud compute ssh fcs-vm-jatin --zone=asia-south1-a

# Linux operations on the virtual machine
hostname
whoami
uname -a
mkdir cloud_lab && cd cloud_lab
echo "Hello from Jatin Khurana (2610990500), Chitkara University" > cloud.txt
cat cloud.txt
df -h /
free -h
exit

# Delete the instance after the experiment
gcloud compute instances delete fcs-vm-jatin --zone=asia-south1-a --quiet

