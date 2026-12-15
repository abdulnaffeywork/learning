#!/usr/bin/env bash
# Walks through the six Kubernetes demonstrations. Press Enter between steps.
# Usage: ./scripts/demo.sh            (interactive)
#        NOPAUSE=1 ./scripts/demo.sh  (run straight through)
set -uo pipefail
NS=task-manager
K="kubectl -n $NS"

step()  { echo; echo "=================================================================="; echo "  $*"; echo "=================================================================="; }
run()   { echo; echo "\$ $*"; eval "$@"; }
pause() { [[ -n "${NOPAUSE:-}" ]] || read -rp $'\n[Enter to continue] ' _; }
api()   { $K exec deploy/frontend -- wget -qO- "http://backend-service:5000$1"; }
backend_pods() { $K get pods -l app=backend -o jsonpath='{.items[*].metadata.name}'; }

step "0. Current state"
run "$K get all"
run "$K get pvc,ingress"
pause

step "1. POD SCALING: backend 1 -> 2 replicas"
run "$K scale deployment backend --replicas=1"
run "$K rollout status deployment/backend"
run "$K get pods -l app=backend"
run "$K scale deployment backend --replicas=2"
run "$K rollout status deployment/backend"
run "$K get pods -l app=backend -o wide"
echo; echo "Requests are load-balanced by backend-service; 'pod' shows who answered:"
for i in 1 2 3 4 5 6; do api /health; echo; done
pause

step "2. SELF-HEALING: delete a backend pod, the ReplicaSet replaces it"
VICTIM=$(backend_pods | awk '{print $1}')
run "$K get rs -l app=backend"
run "$K delete pod $VICTIM --wait=false"
run "$K get pods -l app=backend"
run "$K rollout status deployment/backend"
run "$K get pods -l app=backend"
echo "Deleted: $VICTIM. A new pod with a different name took its place."
pause

step "3. PERSISTENT STORAGE: tasks survive a PostgreSQL pod restart"
run "$K exec deploy/frontend -- wget -qO- --header='Content-Type: application/json' --post-data='{\"title\":\"Persistence check $(date +%H:%M:%S)\"}' http://backend-service:5000/tasks"
echo; echo "Tasks BEFORE restart:"
run "$K exec deploy/postgres -- sh -c 'psql -U \"\$POSTGRES_USER\" -d \"\$POSTGRES_DB\" -c \"SELECT id,title,status FROM tasks ORDER BY id\"'"
PG=$($K get pods -l app=postgres -o jsonpath='{.items[0].metadata.name}')
run "$K delete pod $PG"
run "$K rollout status deployment/postgres"
run "$K wait --for=condition=ready pod -l app=postgres --timeout=120s"
echo; echo "Tasks AFTER restart (new pod: $($K get pods -l app=postgres -o jsonpath='{.items[0].metadata.name}')):"
run "$K exec deploy/postgres -- sh -c 'psql -U \"\$POSTGRES_USER\" -d \"\$POSTGRES_DB\" -c \"SELECT id,title,status FROM tasks ORDER BY id\"'"
run "$K get pv,pvc"
pause

step "4. CONFIGURATION MANAGEMENT: ConfigMap + Secret -> env vars"
run "$K get configmap app-config -o yaml | sed -n '/^data:/,/^kind:/p'"
run "$K describe secret db-credentials"
run "$K get deployment backend -o jsonpath='{.spec.template.spec.containers[0].envFrom}'; echo"
run "$K exec deploy/backend -- env | grep '^DB_' | sed 's/\(DB_PASSWORD=\).*/\1********/'"
pause

step "5. HEALTH MONITORING: liveness + readiness probes"
POD=$(backend_pods | awk '{print $1}')
run "$K describe pod $POD | grep -E 'Liveness|Readiness'"
echo; echo "Stop the database. Backend /ready fails, so pods go NotReady (but stay alive)."
run "$K scale deployment postgres --replicas=0"
echo "waiting 20s for readiness probes to fail..."; sleep 20
run "$K get pods -l app=backend"
run "$K get endpoints backend-service"
echo; echo "Bring the database back:"
run "$K scale deployment postgres --replicas=1"
run "$K rollout status deployment/postgres"
run "$K wait --for=condition=ready pod -l app=backend --timeout=120s"
run "$K get pods -l app=backend"
run "$K get endpoints backend-service"
pause

step "6. NETWORKING: Services and DNS"
run "$K get svc,endpoints"
echo; echo "Frontend pod -> backend-service (DNS):"
run "$K exec deploy/frontend -- nslookup backend-service.$NS.svc.cluster.local 2>/dev/null | tail -3"
run "$K exec deploy/frontend -- wget -qO- http://backend-service:5000/health; echo"
echo; echo "Backend pod -> postgres-service (DNS + TCP):"
run "$K exec deploy/backend -- python -c \"import socket;print('postgres-service ->',socket.gethostbyname('postgres-service'));socket.create_connection(('postgres-service',5432),3);print('TCP 5432 reachable')\""
run "$K exec deploy/backend -- python -c \"import urllib.request;print(urllib.request.urlopen('http://localhost:5000/ready').read().decode())\""
echo; echo "Browser -> Ingress -> frontend-service:"
run "$K get ingress"

step "Demo complete"
