#!/usr/bin/env bash
set -euo pipefail

context=${1:-kind-k8s-day01}
if [[ "$context" != "kind-k8s-day01" ]]; then
  echo "Refusing context '$context'; this lab only accepts kind-k8s-day01." >&2
  exit 2
fi
if ! command -v kubectl >/dev/null 2>&1; then
  echo "kubectl is required" >&2
  exit 1
fi

kubectl --context "$context" cluster-info
kubectl --context "$context" get nodes -o wide
kubectl --context "$context" get namespaces
kubectl --context "$context" -n k8s-day01 get pods -o wide
