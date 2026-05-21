#!/bin/bash
echo "Pulling latest infrastructure configurations..."
git pull origin main

echo "Pulling latest Docker images from GHCR..."
docker compose pull

echo "Restarting Docker Compose services..."
docker compose up -d --remove-orphans

echo "Cleaning up old unused Docker images..."
docker image prune -f