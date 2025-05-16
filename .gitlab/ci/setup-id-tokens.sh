#!/bin/bash
# filepath: .gitlab/ci/setup-id-tokens.sh

# Explicitly export these variables with proper quoting to ensure they expand correctly
export ARM_OIDC_TOKEN="$AZURE_OIDC_TOKEN"
export ARM_USE_OIDC=true
export ARM_CLIENT_ID="$ARM_CLIENT_ID"
export ARM_TENANT_ID="$ARM_TENANT_ID"
export ARM_SUBSCRIPTION_ID="$ARM_SUBSCRIPTION_ID"

# Debug output
echo "Azure OIDC authentication configured"
echo "ARM_CLIENT_ID: ${ARM_CLIENT_ID:0:5}..."
echo "ARM_TENANT_ID: ${ARM_TENANT_ID:0:5}..."
echo "ARM_SUBSCRIPTION_ID: ${ARM_SUBSCRIPTION_ID:0:5}..."
echo "ARM_OIDC_TOKEN set: $([ -n "$ARM_OIDC_TOKEN" ] && echo true || echo false)"