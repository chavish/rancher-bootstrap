#!/bin/bash

# Vars
cluster_name=cis-private-reg
ansible_ssh_user=ubuntu
ansible_ssh_key=~/.ssh/chavister

# Paths
basepath=`pwd`
ansible_path="${basepath}/rke2-ansible"
config_path="${basepath}/cluster_config"
manifest_path="${basepath}/manifests"

# Clear and recreate config dirs
rm -rf ${ansible_path}/inventory/${cluster_name}/group_vars
rm -rf ${ansible_path}/deploy-ready/images
rm -rf ${ansible_path}/deploy-ready/manifests
rm -rf ${ansible_path}/deploy-ready/installer

mkdir -p ${ansible_path}/inventory/${cluster_name}/group_vars
mkdir -p ${ansible_path}/deploy-ready/images
mkdir -p ${ansible_path}/deploy-ready/manifests
mkdir -p ${ansible_path}/deploy-ready/installer

# Move Configs to the Playbook
#cp ${config_path}/registries.yaml ${ansible_path}/deploy-ready/registries.yml
cp ${config_path}/group_all.yaml ${ansible_path}/inventory/${cluster_name}/group_vars/all.yaml
cp ${config_path}/hosts.ini ${ansible_path}/inventory/${cluster_name}/hosts.yml
cp ${manifest_path}/*.yaml ${ansible_path}/deploy-ready/manifests/
cp ${config_path}/pod-security-admission-config.yaml ${ansible_path}/deploy-ready/pod-security-admission-config.yaml
cp ${config_path}/audit-policy.yaml ${ansible_path}/deploy-ready/audit-policy.yaml

ANSIBLE_CONFIG=${ansible_path}/ansible.cfg ansible-playbook -u ${ansible_ssh_user} --key-file=${ansible_ssh_key} -i ${ansible_path}/inventory/${cluster_name}/hosts.yml ${ansible_path}/site.yml -b

