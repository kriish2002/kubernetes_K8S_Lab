# Day 03 — Pods and YAML

## Goal

Create a standalone Pod, inspect its lifecycle, read logs, and understand why a Deployment is preferred for managed workloads.

## Prerequisite

Complete Day 01 and Day 02. Use only the disposable local kind cluster `k8s-day01` and its `k8s-day01` namespace. Run these commands from the repository root.

## Practical

```bash
kubectl --context kind-k8s-day01 get namespace k8s-day01
kubectl --context kind-k8s-day01 apply --dry-run=client -f Day-03/nginx-pod.yaml
kubectl --context kind-k8s-day01 apply -f Day-03/nginx-pod.yaml
kubectl --context kind-k8s-day01 -n k8s-day01 wait --for=condition=Ready pod/nginx-day03 --timeout=120s
kubectl --context kind-k8s-day01 -n k8s-day01 get pod nginx-day03 -o wide
kubectl --context kind-k8s-day01 -n k8s-day01 describe pod nginx-day03
kubectl --context kind-k8s-day01 -n k8s-day01 logs nginx-day03
kubectl --context kind-k8s-day01 -n k8s-day01 port-forward pod/nginx-day03 8083:80
```

From another terminal, visit http://127.0.0.1:8083/ or use `curl --fail http://127.0.0.1:8083/`. Stop port-forwarding with Ctrl+C.

The Pod has its own label so the Day 01 Service does not include it. Readiness checks whether Nginx can serve traffic. Requests guide scheduling; limits cap CPU and memory use.

## Troubleshooting

| Status | First check |
|---|---|
| Pending | Describe the Pod and review scheduling events. |
| ImagePullBackOff | Inspect image name, registry reachability and pull events. |
| CrashLoopBackOff | Use `kubectl --context kind-k8s-day01 -n k8s-day01 logs nginx-day03 --previous`. |
| Running but not Ready | Inspect readiness probe and container logs. |

## Cleanup

```bash
kubectl --context kind-k8s-day01 -n k8s-day01 delete pod nginx-day03 --ignore-not-found
```

Do not delete the shared namespace; Day 01 resources live there too.

## Interview revision

- **What is a Pod?** Kubernetes ki smallest deployable unit, containing one or more containers sharing networking and storage.
- **Pod vs Deployment?** A Deployment manages replica count and replaces deleted Pods. A standalone Pod has no controller to recreate it after deletion.
- **What does Ready mean?** The readiness probe has succeeded; the container can receive traffic when selected by a Service.
