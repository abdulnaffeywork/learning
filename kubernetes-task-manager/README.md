# Kubernetes-Based Task Management Platform

A small task manager (create, view, update, change status, delete, dashboard counts) built as three components (an **nginx/HTML/JS frontend**, a **Flask REST API** and **PostgreSQL**), containerized with Docker and deployed to a **local Minikube cluster**.

The application is deliberately simple. The point of the project is to show how Kubernetes deploys, connects, configures, scales, heals and persists a multi-component application.

![UI](docs/ui-screenshot.png)

---

## 1. Architecture

![Architecture](docs/architecture.png)

```mermaid
flowchart LR
    U[Browser<br/>task-manager.local] --> I[Ingress<br/>ingress-nginx]
    subgraph NS[namespace: task-manager]
      I --> FS[frontend-service<br/>NodePort :80]
      FS --> FP[frontend pod<br/>nginx + HTML/JS]
      FP -- "/api/* → backend-service:5000" --> BS[backend-service<br/>ClusterIP :5000]
      BS --> B1[backend pod 1<br/>Flask]
      BS --> B2[backend pod 2<br/>Flask]
      B1 & B2 -- "postgres-service:5432" --> PS[postgres-service<br/>ClusterIP]
      PS --> PG[postgres pod]
      PG --> PVC[(postgres-pvc 1Gi)]
      CM[ConfigMap app-config] -. env .-> B1 & B2
      SE[Secret db-credentials] -. env .-> B1 & B2 & PG
    end
    PVC --> PV[(postgres-pv<br/>hostPath)]
```

**Request flow**
1. The browser opens `http://task-manager.local`. The **Ingress** routes it to `frontend-service`.
2. The **frontend** (nginx) serves the static UI. Browser calls to `/api/...` are reverse-proxied by nginx to `http://backend-service:5000/...`, using the Service's DNS name, so the browser never needs to know where the backend lives.
3. `backend-service` load-balances across all **ready** backend pods.
4. The **backend** reads its DB settings from environment variables (ConfigMap + Secret) and talks to `postgres-service:5432`.
5. **PostgreSQL** stores data on a **PersistentVolumeClaim**, so data outlives the pod.

Each API response carries an `X-Served-By` header and a `pod` field, and the UI shows it top-right ("served by backend-…"). This makes load-balancing and scaling visible.

## 2. Tech stack

| Layer | Technology |
|---|---|
| Frontend | HTML / CSS / vanilla JavaScript, served by `nginx:1.27-alpine` |
| Backend | Python 3.12, Flask 3, gunicorn, psycopg2 |
| Database | `postgres:16-alpine` (official image) |
| Containers | Docker (+ docker compose for local testing) |
| Orchestration | Minikube (docker driver), kubectl, YAML manifests |

## 3. Project structure

```
kubernetes-task-manager/
├── backend/
│   ├── app.py              REST API (routes, validation, probes)
│   ├── database.py         PostgreSQL access, config from env vars only
│   ├── requirements.txt
│   └── Dockerfile
├── frontend/
│   ├── Dockerfile
│   ├── nginx.conf          static files + /api proxy to backend-service
│   └── src/                index.html, style.css, app.js
├── kubernetes/             applied in filename order with `kubectl apply -f kubernetes/`
│   ├── 00-namespace.yaml
│   ├── 01-configmap.yaml
│   ├── 02-secret.yaml
│   ├── 03-storage.yaml             PersistentVolume + PersistentVolumeClaim
│   ├── 04-postgres-deployment.yaml
│   ├── 05-postgres-service.yaml
│   ├── 06-backend-deployment.yaml  liveness + readiness probes
│   ├── 07-backend-service.yaml
│   ├── 08-frontend-deployment.yaml
│   ├── 09-frontend-service.yaml
│   └── 10-ingress.yaml
├── scripts/
│   ├── deploy.sh           one-shot deploy to Minikube
│   └── demo.sh             the six Kubernetes demonstrations
├── docs/                   architecture diagram, UI screenshot, recorded demo output
├── docker-compose.yml      local test of all containers before Kubernetes
└── README.md
```

The numeric prefixes only fix the apply order (the namespace first). They map to the names suggested in the brief: `namespace.yaml`, `configmap.yaml`, `secret.yaml`, `storage.yaml`, `postgres-deployment.yaml`, and so on.

## 4. REST API

| Method | Path | Description |
|---|---|---|
| GET | `/tasks` | List all tasks (newest first) |
| GET | `/tasks/{id}` | Get one task |
| POST | `/tasks` | Create: `{"title": "...", "description": "...", "status": "Pending"}`. `title` is required. |
| PUT | `/tasks/{id}` | Update any of `title`, `description`, `status` |
| DELETE | `/tasks/{id}` | Delete a task (204) |
| GET | `/stats` | Counts per status + total (dashboard) |
| GET | `/health` | **Liveness**: the process is up (never touches the DB) |
| GET | `/ready` | **Readiness**: PostgreSQL is reachable (503 otherwise) |

`status` must be one of `Pending`, `In Progress` or `Completed`. Invalid input returns **400**, an unknown id returns **404**, and a database outage returns **503**.

Table: `tasks(id SERIAL PK, title, description, status CHECK(...), created_at, updated_at)`. It is created automatically the first time the database is reachable.

## 5. Prerequisites

- Docker Desktop (running)
- Minikube (`brew install minikube`, or the binary from the Minikube releases page)
- kubectl
- About 4 GB RAM and 2 CPUs free for the cluster

No cloud account, registry or payment details are needed. Everything runs locally.

## 6. Step 1: test the containers with Docker (before Kubernetes)

```bash
docker compose up -d --build
# UI:  http://localhost:8080        API direct: http://localhost:5001
curl -X POST localhost:8080/api/tasks -H 'Content-Type: application/json' \
     -d '{"title":"Complete Kubernetes assignment"}'
curl localhost:8080/api/tasks
docker compose down -v
```

The compose service names (`backend-service`, `postgres-service`) match the Kubernetes Service names, so the same images and nginx config work in both.

## 7. Step 2: deploy to Minikube

**One command:**

```bash
./scripts/deploy.sh
```

**Or step by step:**

```bash
# 1. Cluster
minikube start --driver=docker --cpus=2 --memory=4096
kubectl get nodes
kubectl get pods -A
minikube addons enable ingress

# 2. Images: build locally and load into the cluster (no registry needed).
#    Recent Minikube uses containerd, so `minikube image load` is used rather
#    than `minikube docker-env`. Deployments use imagePullPolicy: Never.
docker build -t task-backend:1.1  ./backend
docker build -t task-frontend:1.0 ./frontend
minikube image load task-backend:1.1
minikube image load task-frontend:1.0

# 3. Deploy everything
kubectl apply -f kubernetes/

# 4. Verify
kubectl -n task-manager get pods
kubectl -n task-manager get deployments
kubectl -n task-manager get services
kubectl -n task-manager get pvc
kubectl -n task-manager get ingress
```

> Tip: `kubectl config set-context --current --namespace=task-manager` lets you drop `-n task-manager` from every command.

## 8. Step 3: open the application

**Through Ingress (macOS / docker driver):**

```bash
echo "127.0.0.1 task-manager.local" | sudo tee -a /etc/hosts   # once
minikube tunnel        # keep this running in a separate terminal (asks for password)
```

Then open **http://task-manager.local**.

On Linux you can instead map the Minikube IP directly: `echo "$(minikube ip) task-manager.local" | sudo tee -a /etc/hosts`.

**Fallback without Ingress:**

```bash
minikube service frontend-service -n task-manager   # opens a browser tab
# or
kubectl -n task-manager port-forward svc/frontend-service 8080:80   # http://localhost:8080
```

## 9. Kubernetes concepts used

| Resource | Where | What it does here |
|---|---|---|
| Namespace | `00-namespace.yaml` | Isolates everything in `task-manager` |
| Deployment / ReplicaSet / Pod | `04`, `06`, `08` | Run postgres (1), backend (1→2), frontend (1); the ReplicaSet keeps the desired count |
| Service (ClusterIP) | `05`, `07` | Stable DNS names `postgres-service`, `backend-service` + load balancing |
| Service (NodePort) | `09` | `frontend-service`, also reachable via `minikube service` |
| ConfigMap | `01-configmap.yaml` | `DB_HOST`, `DB_PORT`, `DB_NAME` → env vars (`envFrom`) |
| Secret | `02-secret.yaml` | `DB_USER`, `DB_PASSWORD` → env vars for backend and postgres |
| PersistentVolume | `03-storage.yaml` | 1Gi `hostPath` on the Minikube node (`/data/...` survives `minikube stop/start`), reclaim policy `Retain` |
| PersistentVolumeClaim | `03-storage.yaml` | Postgres requests 1Gi; mounted at `/var/lib/postgresql/data` |
| Ingress | `10-ingress.yaml` | `task-manager.local` → `frontend-service` |
| Liveness probe | backend `/health`, frontend `/healthz`, postgres `pg_isready` | Restart the container if the process hangs |
| Readiness probe | backend `/ready` | Remove the pod from the Service while the DB is unreachable |
| Resource requests/limits | all Deployments | Keep the small cluster stable |

Design notes:
- **Postgres uses `strategy: Recreate`** and one replica, so two database processes never write to the same volume.
- **Liveness and readiness are deliberately different.** Liveness never depends on the database, so a DB outage makes backend pods *NotReady* (traffic stops) rather than putting them into a restart loop. Startup does not wait for the DB either: the API serves `/health` immediately and creates the table once the DB is reachable.
- **No credentials are hardcoded.** If `DB_USER` or `DB_PASSWORD` is missing, `/ready` fails and the pod never receives traffic.

## 10. Demonstrations

Run them all with pauses between steps:

```bash
./scripts/demo.sh            # Enter between steps
NOPAUSE=1 ./scripts/demo.sh  # straight through
```

A full recorded run is in [`docs/demo-output.txt`](docs/demo-output.txt). Summary:

### 1. Pod scaling
```bash
kubectl -n task-manager scale deployment backend --replicas=2
kubectl -n task-manager get pods -l app=backend
```
A second backend pod is created. Repeated requests to `backend-service` are answered alternately by both pods (visible in the `pod` field and in the UI's "served by" badge).

### 2. Self-healing
```bash
kubectl -n task-manager get rs -l app=backend
kubectl -n task-manager delete pod <backend-pod-name>
kubectl -n task-manager get pods -l app=backend -w
```
The ReplicaSet notices only 1 of 2 desired pods and creates a replacement within seconds (in the recorded run: `ContainerCreating` immediately, `Running` 6 s later).

### 3. Persistent storage
```bash
# create tasks in the UI, then:
kubectl -n task-manager delete pod -l app=postgres
kubectl -n task-manager wait --for=condition=ready pod -l app=postgres
kubectl -n task-manager exec deploy/postgres -- \
  sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB" -c "SELECT * FROM tasks"'
```
A new postgres pod starts with the same data, because it mounts the same PVC.

### 4. Configuration management
```bash
kubectl -n task-manager get configmap app-config -o yaml
kubectl -n task-manager describe secret db-credentials
kubectl -n task-manager exec deploy/backend -- env | grep DB_
```
The backend's `envFrom` pulls `DB_HOST`, `DB_PORT` and `DB_NAME` from the ConfigMap and `DB_USER` and `DB_PASSWORD` from the Secret. `database.py` only reads `os.environ`.

### 5. Health monitoring
```bash
kubectl -n task-manager describe pod -l app=backend | grep -E 'Liveness|Readiness'
kubectl -n task-manager scale deployment postgres --replicas=0   # simulate DB outage
kubectl -n task-manager get pods -l app=backend                  # READY 0/1, RESTARTS 0
kubectl -n task-manager get endpoints backend-service            # empty
kubectl -n task-manager scale deployment postgres --replicas=1   # recover → READY 1/1
```

### 6. Networking
```bash
kubectl -n task-manager get svc,endpoints
kubectl -n task-manager exec deploy/frontend -- nslookup backend-service.task-manager.svc.cluster.local
kubectl -n task-manager exec deploy/frontend -- wget -qO- http://backend-service:5000/health
kubectl -n task-manager exec deploy/backend  -- python -c "import socket; print(socket.gethostbyname('postgres-service'))"
```
The frontend reaches the backend, and the backend reaches PostgreSQL, purely by Service DNS names. Pod IPs change on every restart, but Service names and ClusterIPs do not.

## 11. Updating the application (rolling update)

```bash
docker build -t task-backend:1.2 ./backend
minikube image load task-backend:1.2
kubectl -n task-manager set image deployment/backend backend=task-backend:1.2
kubectl -n task-manager rollout status deployment/backend
kubectl -n task-manager rollout undo deployment/backend   # roll back if needed
```

## 12. Cleanup

```bash
kubectl delete -f kubernetes/     # remove the app (PV data on the node is kept: Retain)
minikube stop                     # stop the cluster, keep state
minikube delete                   # delete the cluster entirely
```

## 13. Limitations

- **Secrets are only base64-encoded**, not encrypted at rest by default. They are fine for a local demo, but not for production; there you would use a secret manager or sealed secrets.
- **Single PostgreSQL instance.** There is no replication or backup. Running more replicas would need proper replication (e.g. an operator).
- **`hostPath` storage** ties data to the single Minikube node. A real cluster would use a dynamic StorageClass.
- **No authentication or HTTPS.** These were out of scope by design.
- **Ingress on macOS** needs `minikube tunnel` and an `/etc/hosts` entry.

## 14. Completion checklist

| # | Item | Status / evidence |
|---|---|---|
| 1 | Frontend application works correctly | ✅ `docs/ui-screenshot.png` |
| 2 | Backend REST API works correctly | ✅ CRUD + validation (400/404) tested with curl |
| 3 | PostgreSQL stores task information | ✅ `psql SELECT` in demo 3 |
| 4 | Frontend and backend have Dockerfiles | ✅ `frontend/Dockerfile`, `backend/Dockerfile` |
| 5 | All containers work locally before Kubernetes | ✅ `docker compose up` test |
| 6 | Minikube cluster is running | ✅ `kubectl get nodes` → Ready |
| 7 | Namespace, Pods, Deployments, Services configured | ✅ demo step 0 |
| 8 | ConfigMaps and Secrets configured | ✅ demo 4 |
| 9 | Persistent storage is working | ✅ PVC Bound, demo 3 |
| 10 | Ingress provides local application access | ✅ `task-manager.local` via ingress-nginx |
| 11 | Readiness and liveness probes are working | ✅ demo 5 |
| 12 | Backend scaling demonstrated | ✅ demo 1 |
| 13 | Self-healing demonstrated | ✅ demo 2 |
| 14 | Database persistence tested | ✅ demo 3 |
| 15 | README and architecture diagram prepared | ✅ this file, `docs/architecture.png` |
