#!/bin/bash

# QnD script to uninstall RKE2, useful for testing purposes
ansible_ssh_key=~/.ssh/rgs05032024

# Replace the list of IPs with your EC2 instances' IPs 
ansible --key-file={$ansible_ssh_key} -b -i 10.0.4.50,10.0.4.51,10.0.4.52 all -u ubuntu -a "/usr/local/bin/rke2-uninstall.sh"
