
#!/usr/bin/env bash

set -euo pipefail

CONTEXT="${1:?Usage: $0 KUBERNETES_CONTEXT}"
NAMESPACE="shopkart-pod-lab"
POD="shopkart-pod"

K=(kubectl --context="$CONTEXT" -n "$NAMESPACE")

echo "=================================="
echo "SHOPKART APPLICATION HEALTH CHECK"
echo "=================================="
echo "Context: $CONTEXT"
echo "Namespace: $NAMESPACE"
echo "Date: $(date)"

echo
echo "===== POD STATUS ====="
"${K[@]}" get pod "$POD" -o wide

echo
echo "===== POD CONDITIONS ====="
"${K[@]}" get pod "$POD" \
  -o jsonpath='{range .status.conditions[*]}{.type}{" = "}{.status}{"\n"}{end}'

echo
echo "===== QOS CLASS ====="
"${K[@]}" get pod "$POD" \
  -o jsonpath='{.status.qosClass}{"\n"}'

echo
echo "===== INIT CONTAINER LOGS ====="
"${K[@]}" logs "$POD" -c prepare-content

echo
echo "===== SIDECAR HEALTH LOGS ====="
"${K[@]}" logs "$POD" -c health-monitor --tail=5

echo
echo "===== SERVICE ENDPOINTS ====="
"${K[@]}" get endpointslices \
  -l kubernetes.io/service-name=shopkart-service

echo
echo "===== RESOURCE CONSUMPTION ====="
if ! "${K[@]}" top pod "$POD" --containers; then
  echo "Metrics API unavailable"
fi

echo
echo "===== READINESS CHECK ====="
"${K[@]}" wait --for=condition=Ready \
  pod/"$POD" --timeout=60s

echo
echo "===== HTTP SMOKE TEST ====="
"${K[@]}" exec debug-client -- \
  wget -T 5 -qO- http://shopkart-service

echo
echo "Application readiness and HTTP checks passed."

