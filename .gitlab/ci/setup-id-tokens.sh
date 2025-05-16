#!/bin/bash
# filepath: .gitlab/ci/setup-id-tokens.sh

# Export the Azure OIDC token for the provider to use
export ARM_OIDC_TOKEN=$AZURE_OIDC_TOKEN
export ARM_USE_OIDC=true

# Display authentication debug info
echo "Azure OIDC authentication configured"
echo "ARM_CLIENT_ID: ${ARM_CLIENT_ID:0:5}..."
echo "ARM_TENANT_ID: ${ARM_TENANT_ID:0:5}..."
echo "ARM_SUBSCRIPTION_ID: ${ARM_SUBSCRIPTION_ID:0:5}..."
echo "ARM_OIDC_TOKEN set: $([ -n "$ARM_OIDC_TOKEN" ] && echo true || echo false)"