#!/bin/bash
set -e

echo "=== Starting Docker build and publish ==="

# Login to GitLab container registry
echo "Logging into container registry..."
echo "$CI_REGISTRY_PASSWORD" | docker login -u "$CI_REGISTRY_USER" --password-stdin $REGISTRY_URL

# Try to pull cached images
echo "Pulling cached images..."
docker pull $REGISTRY_URL/$PROJECT_PATH/backend:latest || echo "No final cache image found"
docker pull $REGISTRY_URL/$PROJECT_PATH/backend:build-cache || echo "No build cache image found"

# Build the build stage and cache it
echo "Building build-stage image..."
docker build \
  --target build \
  --cache-from $REGISTRY_URL/$PROJECT_PATH/backend:build-cache \
  --tag $REGISTRY_URL/$PROJECT_PATH/backend:build-cache \
  --file Dockerfile .
      
# Build the final image using both caches
echo "Building final image..."
docker build \
  --cache-from $REGISTRY_URL/$PROJECT_PATH/backend:build-cache \
  --cache-from $REGISTRY_URL/$PROJECT_PATH/backend:latest \
  --tag $REGISTRY_URL/$PROJECT_PATH/backend:$CI_COMMIT_SHORT_SHA \
  --tag $REGISTRY_URL/$PROJECT_PATH/backend:latest \
  --file Dockerfile .

# Push all images
echo "Pushing images to registry..."
docker push $REGISTRY_URL/$PROJECT_PATH/backend:$CI_COMMIT_SHORT_SHA
docker push $REGISTRY_URL/$PROJECT_PATH/backend:latest
docker push $REGISTRY_URL/$PROJECT_PATH/backend:build-cache

echo "=== Docker build and publish completed successfully ==="