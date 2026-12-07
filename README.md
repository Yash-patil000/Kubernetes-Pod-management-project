# ShopKart Kubernetes Pod Management

## Objective

Demonstrate advanced Kubernetes Pod architecture,
resource management and application troubleshooting.

## Features

- Multi-container Pod
- Regular init container
- Native sidecar container
- Shared networking and storage
- Downward API
- Readiness and liveness probes
- Lifecycle hooks
- Burstable QoS
- Automated health inspection
- Application failure simulation

## Deployment

kubectl apply -f manifests/namespace.yaml
kubectl apply -f manifests/pod.yaml
kubectl apply -f manifests/service.yaml
kubectl apply -f manifests/debug-client.yaml
