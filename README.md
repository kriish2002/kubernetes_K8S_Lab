# Kubernetes K8S Lab — 20-Day Hands-on Course

Learn Kubernetes from scratch through **20 daily labs**. Each day contains easy Hinglish notes, working manifests, explained commands, troubleshooting, and interview Q&A.

> **Available labs:** Day 01 — Kubernetes fundamentals; Day 02 — local cluster and kubectl context; Day 03 — Pods and YAML.

## Learning roadmap

| Day | Topic | Day | Topic |
|---|---|---|---|
| 01 | Architecture + first deployment | 11 | PV, PVC, StorageClass |
| 02 | Local cluster + kubectl | 12 | StatefulSet + DaemonSet |
| 03 | Pods + YAML | 13 | Jobs + CronJobs |
| 04 | ReplicaSet | 14 | Scheduling, taints, affinity |
| 05 | Deployment deep dive | 15 | Ingress |
| 06 | Scaling, rollouts, rollback | 16 | Probes, requests and limits |
| 07 | Services | 17 | HPA, RBAC and security |
| 08 | Networking + DNS | 18 | Helm + monitoring |
| 09 | Namespaces | 19 | AKS + troubleshooting |
| 10 | ConfigMaps + Secrets | 20 | End-to-end CI/CD project |

## Day 01 — Start here

**[Open Day 01 lab](Day-01/README.md)**

Includes:
- [Concept notes](Day-01/Notes.md)
- [Command reference](Day-01/Commands.md)
- [Nginx Deployment YAML](Day-01/Practical/nginx-deployment.yaml)
- [Nginx Service YAML](Day-01/Practical/nginx-service.yaml)
- [Troubleshooting guide](Day-01/Troubleshooting.md)
- [Interview Q&A](Day-01/Interview-QA.md)

## Day 02 — Local cluster and kubectl

**[Open Day 02 lab](Day-02/README.md)** — read-only cluster inspection and context safety.

## Day 03 — Pods and YAML

**[Open Day 03 lab](Day-03/README.md)** — standalone Pod, readiness, logs and safe cleanup.

### Prerequisites

- Docker Desktop or a working Docker Engine
- `kubectl`
- `kind` (Kubernetes in Docker)
- A terminal (PowerShell, Bash or VS Code terminal)

Never commit kubeconfig credentials, tokens or secrets. Use a disposable local lab cluster.

## Course workflow

1. Read daily notes and understand **why** each component exists.
2. Run commands yourself and observe outputs.
3. Edit the YAML, deploy again, and troubleshoot deliberately.
4. Review interview questions.
5. Commit the day's verified lab files and document anything learned.

**Important:** Repository YAML is educational; deployment output depends on your local Kubernetes cluster. No live cluster deployment is claimed here.
