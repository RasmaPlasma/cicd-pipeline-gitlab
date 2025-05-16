#!/bin/bash

# This script updates the DuckDNS record with the current public IP

# Get command line arguments
DOMAIN=${1:-$DOMAIN_NAME}
TOKEN=${2:-$DUCKDNS_TOKEN}

# Get the current public IP address
PUBLIC_IP=$(curl -s http://checkip.amazonaws.com)

if [ -z "$PUBLIC_IP" ]; then
  echo "Failed to get public IP address"
  exit 1
fi

echo "Updating DuckDNS record for $DOMAIN with IP $PUBLIC_IP"

# Update DuckDNS
RESPONSE=$(curl -s "https://www.duckdns.org/update?domains=$DOMAIN&token=$TOKEN&ip=$PUBLIC_IP")

if [ "$RESPONSE" = "OK" ]; then
  echo "DuckDNS update successful"
  exit 0
else
  echo "DuckDNS update failed: $RESPONSE"
  exit 1
fi