#!/bin/bash
set -e

echo "=== Setting up Ansible environment ==="

PROJECT_ROOT=${PROJECT_ROOT:-$CI_PROJECT_DIR}

# Load VM IP from file using absolute path
export VM_IP_ADDRESS=$(cat $PROJECT_ROOT/infrastructure/vm_ip.txt)
echo "Loaded VM IP: $VM_IP_ADDRESS"

# Install required packages
echo "Installing required packages..."
apk add --no-cache openssh-client ansible curl

# Setup SSH config
echo "Setting up SSH configuration..."
mkdir -p ~/.ssh
echo "$SSH_PRIVATE_KEY" > /tmp/rm-infra3-ssh-key
chmod 600 /tmp/rm-infra3-ssh-key

# Create SSH config
echo "Host *
  StrictHostKeyChecking no
  UserKnownHostsFile=/dev/null" > ~/.ssh/config
chmod 600 ~/.ssh/config

# Start SSH agent and add key
echo "Starting SSH agent and adding key..."
eval $(ssh-agent -s)
ssh-add /tmp/rm-infra3-ssh-key

# Create Ansible inventory
echo "Creating Ansible inventory..."
cd infrastructure/ansible
echo "[azure_vms]" > inventory.ini
echo "rm-vm ansible_host=$VM_IP_ADDRESS ansible_user=azureuser ansible_ssh_private_key_file=/tmp/rm-infra3-ssh-key" >> inventory.ini

echo "=== Ansible setup completed successfully ==="