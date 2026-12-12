#!/bin/sh

REPO='merlos'

IMAGE='dnscrypt-proxy'

# Version YYYY-MM-DD
VERSION=$(date +'%Y-%m-%d')

# Build for amd64 
docker build --platform linux/amd64 -t $REPO/$IMAGE:latest -t $REPO/$IMAGE:$VERSION .

# Push to repository
docker push $REPO/$IMAGE:latest
docker push $REPO/$IMAGE:$VERSION
