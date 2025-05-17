#!/bin/bash
set -e

echo "=== Extracting VM IP address ==="
cd ${GITLAB_TOFU_ROOT_DIR}

# Extract IP address from Terraform output
if command -v jq &> /dev/null; then
  VM_IP_ADDRESS=$(gitlab-tofu output -json | jq -r '.public_ip_address.value' 2>/dev/null)
  
  # If jq fails or returns null, fall back to direct output and grep
  if [ -z "$VM_IP_ADDRESS" ] || [ "$VM_IP_ADDRESS" = "null" ]; then
    VM_IP_ADDRESS=$(gitlab-tofu output public_ip_address 2>/dev/null | grep -oE '\b([0-9]{1,3}\.){3}[0-9]{1,3}\b' | tr -d '"')
  fi
else
  # If jq is not available, use grep directly
  VM_IP_ADDRESS=$(gitlab-tofu output public_ip_address 2>/dev/null | grep -oE '\b([0-9]{1,3}\.){3}[0-9]{1,3}\b' | tr -d '"')
fi

if [ -z "$VM_IP_ADDRESS" ]; then
  echo "Failed to extract VM IP address"
  exit 1
fi

echo "Extracted VM IP: $VM_IP_ADDRESS"
echo "$VM_IP_ADDRESS" > ../vm_ip.txt

echo "=== VM IP extraction completed successfully ==="