#!/bin/bash

# QnD script to uninstall RKE2, useful for testing purposes
ansible_ssh_key=~/.ssh/chavister

# Replace the list of IPs with your EC2 instances' IPs 
ansible --key-file={$ansible_ssh_key} -b -i 10.0.4.72,10.0.4.73,10.0.4.74 all -u ubuntu -a "/usr/local/bin/rke2-uninstall.sh"
