# Day 01 Notes — Kubernetes in Easy Hinglish

## 1. Kubernetes kya hai?

Kubernetes (K8s) **open-source container orchestration platform** hai. Multiple application containers ko deploy, monitor, scale, recover aur network karne mein help karta hai.

**Why Kubernetes?** Manual Docker containers ka restart, scaling aur node failures handle karna complex hota hai. K8s desired replicas maintain karne ki koshish karta hai; healthy nodes/resources available hona zaroori hai.

### Docker vs Kubernetes

| Docker / Container runtime | Kubernetes |
|---|---|
| Container images build/run kar sakte ho | Containers ko large-scale orchestrate karta hai |
| `docker run nginx` | `kubectl apply -f deployment.yaml` |
| Individual container-focused | Cluster, Pod, Deployment, Service-focused |
| Image building is outside Kubernetes | Runs compatible OCI images via runtime |

Kubernetes generally **containerd/CRI-O type CRI runtimes** use karta hai; `kind` Docker containers ke andar Kubernetes nodes create kar sakta hai.

## 2. Important objects

- **Container:** App + required user-space dependencies packaged as an image.
- **Pod:** Smallest deployable unit; one or more containers share networking/storage context.
- **Node:** A machine (VM/physical) where Pods can run.
- **Cluster:** Control plane + one or more nodes.
- **Namespace:** Logical grouping of API resources.
- **Deployment:** Desired replicas, rolling updates and lifecycle of stateless workloads.
- **ReplicaSet:** Makes sure specified number of matching pods exist; Deployment normally owns it.
- **Service:** Stable network endpoint/DNS abstraction for selected pods.

## 3. Control-plane components

| Component | Kaam | Example |
|---|---|---|
| `kube-apiserver` | API entry point; validates and processes requests | `kubectl apply` sends requests here |
| `etcd` | Distributed key-value store for cluster state | Desired Deployment state stored here |
| `kube-scheduler` | Assigns unscheduled Pods to suitable nodes | Pod scheduled on a node with available capacity |
| `kube-controller-manager` | Runs reconciliation controllers | Replaces missing ReplicaSet pods |
| `cloud-controller-manager` | Integrates supported cloud features | Cloud load-balancer or node integration |

A local kind cluster does not require a cloud-controller-manager for this lab.

## 4. Node components

| Component | Kaam |
|---|---|
| `kubelet` | Ensures assigned Pod containers run and reports status |
| Container runtime | Pulls/starts/stops containers via CRI (e.g. containerd) |
| `kube-proxy` | Implements Service traffic routing when deployed |
| CNI plugin | Implements Pod networking |
 
## 5. How one kubectl deployment flows

1. You submit `kubectl apply -f deployment.yaml`.
2. API Server processes the Deployment object and state is persisted.
3. Deployment controller creates/updates a ReplicaSet.
4. ReplicaSet controller creates the required Pods.
5. Scheduler binds unscheduled Pods to nodes.
6. Node kubelet instructs container runtime to pull image and start containers.
7. Service selectors identify ready Pods; traffic routes to their endpoints.

**Desired state** = 2 replicas; **actual state** = perhaps 1 running. Controllers continuously reconcile until desired and actual match, subject to resources and failures.

## 6. Common YAML concepts

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: nginx
spec:
  replicas: 2
```

- `apiVersion`: API group and version.
- `kind`: Resource type.
- `metadata`: Resource identity / labels.
- `spec`: Desired state.
- `status`: Observed state (reported by cluster, not normally authored in manifests).

## 7. Practical interview scenario

**Q:** Deployment says 3 replicas, only 2 are ready. What would you check?

**A:** First check `kubectl get pods`, `kubectl describe deployment`, then `kubectl describe pod` and `kubectl logs`. Review events for scheduling, image pull, readiness probes, or insufficient CPU/memory. Fix root cause and verify 3/3 ready.

## 8. Production notes

- Never execute a manifest blindly; check current context and namespace.
- Do not expose secrets in plain YAML or GitHub.
- Local demo uses a pinned **major/minor** Nginx tag. Production should pin a tested digest, use resource limits, security context and monitoring.
- A successful `kubectl apply` does not itself guarantee application availability.
