# rancher-bootstrap

This repo leverages the [RKE2 Ansible playbook](https://github.com/ranchergovernment/rke2-ansible). The RKE2 Ansible playbook is a powerful, idempotent tool for deploying RKE2.

The goal of this repo is to make installing RKE2 and Rancher easier during onboarding, and to provide some insight into the tooling new RGS engineers will work with everyday. Hopefully, it also represents another step towards a standardized deployment model RGS Engineers can use for consistent, repeatable results. 

## TL;DR

1. Update `cluster_config/hosts.ini` with the IPs of your VMs. Optionally, update `uninstall.sh` with your IPs of your VMs.
1. Update `cluster_config/group_all.yaml` with appropriate values. This will include the `rke2_install_version` variable, and the `tls-san` section of RKE2's `config.yaml` file. 
1. Update `manifests/00-kube-vip.yaml` with an IP address available in your subnet, (e.g. 10.7.2.0/24 in the rancher.lab). 
1. Run `build.sh`

## Under the Hood

`build.sh` copies the configuration files (in `cluster_config/`) and the post-deploy manifests (in `manifests/`) to the appropriate places in the RKE2 Ansible playbook. When all of the files are in place, it runs the `ansible-playbook` command to trigger the full deployment. The playbook is idempotent. This means if you encounter a problem, you can make a fix in the configuration and re-run `build.sh` without issue. This also allows you to easily update RKE2 and Rancher versions with 0 expected downtime.

## The Playbook

The playbook is a powerful, extensible way to install RKE2 and any number of other applications. You should take time to review its documentation. You should be aware of the following:

* The playbook is idempotent.
* The playbook can easily update RKE2 with 0 downtime.
* The playbook can be extended to install other applications, such as Kube-VIP and Rancher.
* The playbook can be configured to use a private registry.

## Cluster Config

* `hosts.ini` - This defines the IPs (or hostnames) the Ansible playbook will run against.
* `group_all.yaml` - Defines the Group Variables for the Ansible playbook. This file has some important variables:
  * `rke2_install_version` - Defines the RKE2 version to install.
  * `rke2_manifest_config_post_run_directory` - Where the post-deploy manifests reside. 
  * `cluster_rke2_config` - Essentially, this section defines RKE2's `config.yaml` [file](https://docs.rke2.io/install/configuration). 

## The Manifests Directory

This directory contains your post-deploy manifests. These manifests are installed immediately after RKE2 is installed and running on the target system(s). `cluster_config/group_all.yaml` defines where these manifests are. 

* `00-kube-vip.yaml` - Installs [Kube-Vip](https://kube-vip.io/): Kube-Vip bind a VIP (virtual IP) to an interface in your cluster. The virtual IP can act as both a loadbalancer and fixed registration address for high availability (HA) kubernetes.
* `10-cert-manager.yaml` - Installs [Cert-Manager](https://cert-manager.io/): Cert-Manager is certificate controller for Kubernetes. In our case, it is responsible for generating the self-signed certificates Rancher will require.
* `20-rancher.yaml` - Defines the version of Rancher you will install and from where you will install it. 
* `21-rancher-values.yaml` - Essentially, the `values.yaml` of our Rancher deployment. Here we use [sslip.io](https://sslip.io/) to give rancher a FQDN.
