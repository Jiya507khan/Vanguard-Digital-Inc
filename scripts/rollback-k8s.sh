#!/usr/bin/env bash
set -euo pipefail
NAMESPACE="${1:-sis-staging}"
DEPLOYMENT="${2:-sis}"
kubectl -n "$NAMESPACE" rollout undo "deployment/$DEPLOYMENT"
kubectl -n "$NAMESPACE" rollout status "deployment/$DEPLOYMENT"
