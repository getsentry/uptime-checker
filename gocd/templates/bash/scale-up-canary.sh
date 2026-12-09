#!/bin/sh
# Runs the canary at the primary's replica count. Its replicas aren't in
# Git, so Argo CD leaves the count alone.
set -eu

region_env=$(regions-project-env-vars --region="${SENTRY_REGION}")
eval "${region_env}"

/devinfra/scripts/get-cluster-credentials

prod_replicas=$(kubectl get statefulset -l "service=uptime-checker,env=primary" -o jsonpath='{.items[0].spec.replicas}')
canary_statefulset=$(kubectl get statefulset -l "service=uptime-checker,env=canary" -o jsonpath='{.items[0].metadata.name}')
echo "Scaling ${canary_statefulset} to ${prod_replicas} replicas to match production"
kubectl scale statefulset "${canary_statefulset}" --replicas="${prod_replicas}"
echo "Waiting for canary rollout to complete..."
kubectl rollout status "statefulset/${canary_statefulset}" --timeout=600s
echo "Canary rollout complete"
