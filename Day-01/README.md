# Day 01 — Kubernetes Fundamentals, Architecture & First Deployment

**Goal:** Understand Kubernetes components and run an Nginx application on a local cluster.

**Estimated hands-on effort:** ~2–4 hours depending on your machine and setup.

## Learning outcomes

By the end of this lab, you should be able to:
1. Explain **container vs pod vs node vs cluster**.
2. Describe how Kubernetes reconciles *desired state* to *actual state*.
3. Identify control-plane components and worker-node components.
4. Create a disposable local `kind` cluster and inspect it.
5. Apply a Deployment and Service, access Nginx, and safely clean up.
6. Troubleshoot `Pending`, `ImagePullBackOff`, and `CrashLoopBackOff` symptoms.

## 1. Easy Hinglish analogy

Suppose a restaurant needs **3 cooks** at all times:
- **Containers** = individual cooks performing the job.
- **Pods** = smallest Kubernetes unit that runs one or more closely related containers.
- **Worker nodes** = kitchens where pods operate.
- **Cluster** = all kitchens together.
- **Deployment** = your order: “always keep 3 Nginx pods running”.
- **Controller** = manager who replaces missing pods.
- **Scheduler** = assigns newly created pods to suitable worker nodes.
- **Service** = stable address for reaching pods even when individual pod IPs change.

Kubernetes is a **container orchestrator**: it helps deploy, scale, recover and expose containerized apps. It does not build container images; Docker or another builder can build images first.

## 2. Architecture at a glance

```text
                   You: kubectl apply -f ...
                             |
                    Kubernetes API Server
                             |
           +-----------------+-----------------+
           |                 |                 |
          etcd        Controller Manager   Scheduler
     (cluster state)  (reconciliation)   (pod placement)
                             |
                 Control Plane
                             |
     ---------------------------------------------------
               Worker Node (kind node)
           kubelet + container runtime
                 |                   |
             Nginx Pod            Other Pods
                 |
          Service (stable networking)
```

Read [Notes.md](Notes.md) for each component and how the full request works.

## 3. Setup (choose a terminal)

Confirm Docker Engine is running:

```bash
docker version
docker info
kubectl version --client
kind version
```

**Install tools** from official instructions if missing: [kind quick start](https://kind.sigs.k8s.io/docs/user/quick-start/) and [kubectl install](https://kubernetes.io/docs/tasks/tools/). Docker Desktop must be started before using kind.

Create a local cluster (the name prevents accidental targeting of a production cluster):

```bash
kind create cluster --name k8s-day01
kubectl config current-context
kubectl get nodes -o wide
kubectl get pods -A
```

Expected context: `kind-k8s-day01`. If your context is different, **do not apply the manifests** until you select the intended local context:

```bash
kubectl config use-context kind-k8s-day01
```

## 4. Deploy Nginx

Run these from the **repository root**:

```bash
kubectl apply --context kind-k8s-day01 -f Day-01/Practical/nginx-deployment.yaml
kubectl apply --context kind-k8s-day01 -f Day-01/Practical/nginx-service.yaml
kubectl --context kind-k8s-day01 -n k8s-day01 rollout status deployment/nginx --timeout=120s
kubectl --context kind-k8s-day01 -n k8s-day01 get deployments,pods,services -o wide
```

**Windows PowerShell or Bash — open another terminal:**

```bash
kubectl --context kind-k8s-day01 -n k8s-day01 port-forward service/nginx 8080:80
```

Visit **http://localhost:8080**. You should see the Nginx welcome page. `port-forward` runs until stopped with **Ctrl+C**.

## 5. Practice changes

1. Observe desired vs actual replicas: `kubectl --context kind-k8s-day01 -n k8s-day01 get deployment nginx`.
2. Scale to 3 replicas: `kubectl --context kind-k8s-day01 -n k8s-day01 scale deployment/nginx --replicas=3`.
3. List pods: `kubectl --context kind-k8s-day01 -n k8s-day01 get pods -o wide`.
4. Delete **one** Nginx pod (using its exact name) and observe a new replacement pod. This demonstrates reconciliation.
5. Restore 2 replicas: `kubectl --context kind-k8s-day01 -n k8s-day01 scale deployment/nginx --replicas=2`.

## 6. Verify + clean up

```bash
kubectl --context kind-k8s-day01 -n k8s-day01 get deployment nginx
kubectl --context kind-k8s-day01 -n k8s-day01 get service nginx
kubectl --context kind-k8s-day01 -n k8s-day01 describe deployment nginx
kubectl --context kind-k8s-day01 delete namespace k8s-day01
kind delete cluster --name k8s-day01
```

**Caution:** Deleting the namespace and cluster removes the lab's resources. Do not run delete commands against other contexts.

## 7. Revision + interview prep

- [Architecture notes](Notes.md)
- [Commands explained](Commands.md)
- [Common failures](Troubleshooting.md)
- [Interview questions](Interview-QA.md)

### Practice checklist

- [ ] Local cluster `kind-k8s-day01` exists.
- [ ] I can explain all control-plane components.
- [ ] Nginx Deployment reports 2/2 available.
- [ ] Nginx Service has port 80.
- [ ] Port-forward responds at localhost:8080.
- [ ] I scaled pods and observed recovery after deletion.
- [ ] I cleaned up the disposable cluster.
