#!/usr/bin/env bash
# One-shot deployment: start Minikube, enable Ingress, build images inside
# Minikube's Docker daemon, apply all manifests and wait for rollouts.
set -euo pipefail
cd "$(dirname "$0")/.."
NS=task-manager

echo "==> Starting Minikube (if not running)"
minikube status >/dev/null 2>&1 || minikube start --driver=docker --cpus=2 --memory=4096

echo "==> Enabling Ingress addon"
minikube addons enable ingress

echo "==> Building images locally and loading them into Minikube"
# Recent Minikube uses containerd as runtime, so `minikube docker-env` is not
# available; build with local Docker and copy the images into the cluster.
docker build -t task-backend:1.1 ./backend
docker build -t task-frontend:1.0 ./frontend
minikube image load task-backend:1.1
minikube image load task-frontend:1.0

echo "==> Waiting for the ingress controller"
kubectl wait --namespace ingress-nginx --for=condition=ready pod \
  --selector=app.kubernetes.io/component=controller --timeout=180s

echo "==> Applying Kubernetes manifests"
kubectl apply -f kubernetes/

echo "==> Waiting for rollouts"
for d in postgres backend frontend; do
  kubectl -n "$NS" rollout status deployment/"$d" --timeout=180s
done

kubectl -n "$NS" get pods,deployments,services,pvc,ingress
cat <<MSG

Done. To open the app through Ingress:
  1) (once)  echo "127.0.0.1 task-manager.local" | sudo tee -a /etc/hosts
  2) run in a separate terminal and keep it open:  minikube tunnel
  3) open http://task-manager.local
Fallback without Ingress:  minikube service frontend-service -n $NS
MSG
