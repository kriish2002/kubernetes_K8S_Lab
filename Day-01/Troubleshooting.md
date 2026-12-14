# Day 01 Troubleshooting — Symptoms to Commands

## Cluster creation fails

**Symptoms:** `kind create cluster` hangs/fails; cannot connect to Docker daemon.

**Checks:**
```bash
docker info
kind get clusters
kubectl config get-contexts
```
**Fix:** Start Docker Desktop/Engine, check memory/disk space, inspect kind output. Do not delete an unrelated cluster.

## kubectl says connection refused / localhost:8080

**Likely:** Wrong or missing kubeconfig/context.

```bash
kubectl config get-contexts
kubectl config use-context kind-k8s-day01
kubectl --context kind-k8s-day01 cluster-info
```
If context is missing, check whether the kind cluster exists.

## Pod is Pending

```bash
kubectl --context kind-k8s-day01 -n k8s-day01 get pods
kubectl --context kind-k8s-day01 -n k8s-day01 describe pod <pod-name>
```
Check Events for insufficient CPU/memory or node not ready. Confirm `kubectl --context kind-k8s-day01 get nodes`.

## ImagePullBackOff / ErrImagePull

```bash
kubectl --context kind-k8s-day01 -n k8s-day01 describe pod <pod-name>
```
Inspect image name/tag, registry reachability, rate limits and authentication. Do **not** commit registry credentials to the repo.

## CrashLoopBackOff

```bash
kubectl --context kind-k8s-day01 -n k8s-day01 logs <pod-name> --previous
kubectl --context kind-k8s-day01 -n k8s-day01 describe pod <pod-name>
```
Investigate app startup, exit code, required environment values, and probe failures.

## Service not reachable from localhost

1. Check `kubectl --context kind-k8s-day01 -n k8s-day01 get svc nginx`.
2. Check ready pods and matching labels: `kubectl --context kind-k8s-day01 -n k8s-day01 get pods --show-labels`.
3. Check endpoints: `kubectl --context kind-k8s-day01 -n k8s-day01 get endpointslices -l kubernetes.io/service-name=nginx`.
4. Keep `kubectl --context kind-k8s-day01 -n k8s-day01 port-forward svc/nginx 8080:80` running.
5. If port 8080 is occupied, run `port-forward svc/nginx 9090:80`.

## Debugging method for interviews

**Observe symptom → check resource status → describe/events → logs → isolate cause → remediate → verify → document.**

Always note the active cluster context and namespace before destructive commands.
