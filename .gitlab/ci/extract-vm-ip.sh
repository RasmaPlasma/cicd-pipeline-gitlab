#!/bin/bash
set -e

echo "=== Extracting VM IP address ==="
cd ${GITLAB_TOFU_ROOT_DIR}

# Detect if we're in plan or apply stage
IS_PLAN_STAGE=false
if [[ "${CI_JOB_STAGE}" == "validate" || "${CI_JOB_NAME}" == "plan" ]]; then
  echo "Detected plan stage - will create placeholder file"
  IS_PLAN_STAGE=true
fi

# Try to extract IP address from Terraform output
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

# Handle the case where no IP address is found
if [ -z "$VM_IP_ADDRESS" ]; then
  if [ "$IS_PLAN_STAGE" = true ]; then
    echo "No IP address available yet (this is normal during plan)"
    echo "placeholder-ip-from-plan-stage" > ../vm_ip.txt
  else
    echo "Failed to extract VM IP address during apply stage!"
    echo "placeholder-ip-no-vm-found" > ../vm_ip.txt
    # Only exit with error during apply stage
    exit 1
  fi
else
  echo "Extracted VM IP: $VM_IP_ADDRESS"
  echo "$VM_IP_ADDRESS" > ../vm_ip.txt
fi

echo "=== VM IP extraction completed successfully ==="