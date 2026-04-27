#!/bin/bash

CONTAINER_NAME=project_dashboard_1

STATUS=$(docker inspect --format='{{.State.Health.Status}}' $CONTAINER_NAME)

echo "Health Status: $STATUS"

if [ "$STATUS" == "healthy" ]; then
  exit 0
else
  exit 1
fi