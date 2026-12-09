#!/bin/bash
# Experiment 12: Virtualization: creating and using a virtual machine
# Student: Jatin Khurana | Roll No: 2610990500 | Chitkara University
# Reference commands: run them one by one in the terminal and take screenshots.

# Commands (host system)
lscpu | grep Virtualization
VBoxManage createvm --name "FCS-Ubuntu-Jatin" --ostype Ubuntu_64 --register
VBoxManage modifyvm "FCS-Ubuntu-Jatin" --memory 2048 --cpus 2 --nic1 nat
VBoxManage createmedium disk --filename ~/FCS-Ubuntu-Jatin.vdi --size 20480
VBoxManage storagectl "FCS-Ubuntu-Jatin" --name "SATA" --add sata
VBoxManage storageattach "FCS-Ubuntu-Jatin" --storagectl "SATA" --port 0 --device 0 --type hdd --medium ~/FCS-Ubuntu-Jatin.vdi
VBoxManage startvm "FCS-Ubuntu-Jatin" --type headless
VBoxManage list runningvms

# Command inside the guest
systemd-detect-virt

