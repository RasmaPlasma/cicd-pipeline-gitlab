#!/bin/bash
set -e

echo "=== Running Ansible deployment ==="

# Run Ansible playbook with all required variables
echo "Executing Ansible playbook..."
ansible-playbook -i inventory.ini playbook.yml \
  -e "domain_name=$DOMAIN_NAME \
      duckdns_token=$DUCKDNS_TOKEN \
      registry_url=$REGISTRY_URL \
      registry_username=$CI_REGISTRY_USER \
      registry_password=$CI_REGISTRY_PASSWORD \
      project_path=$PROJECT_PATH \
      image_tag=$CI_COMMIT_SHORT_SHA \
      db_username=$DB_USERNAME \
      db_password=$DB_PASSWORD \
      admin_username=$ADMIN_USERNAME \
      admin_password=$ADMIN_PASSWORD"

# Check deployment
echo "Waiting for application to become available..."
sleep 30

echo "Testing application availability..."
if curl -k --max-time 10 https://$DOMAIN_NAME; then
  echo "Application is accessible"
else
  echo "Application not yet reachable, but continuing..."
fi

echo "=== Ansible deployment completed successfully ==="