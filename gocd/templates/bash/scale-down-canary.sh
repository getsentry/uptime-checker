#!/bin/sh
set -eu

region_env=$(regions-project-env-vars --region="${SENTRY_REGION}")
eval "${region_env}"

/devinfra/scripts/get-cluster-credentials

echo "Scaling canary back down to 0 replicas..."
kubectl scale statefulset -l "service=uptime-checker,env=canary" --replicas=0
echo "Canary scaled down"
