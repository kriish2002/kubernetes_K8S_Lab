# Day 02 — Local cluster and kubectl context

## Goal
Learn to identify the target cluster, inspect nodes and namespaces, and avoid accidental production actions.

## Prerequisites
Complete [Day 01](../Day-01/README.md) and keep or recreate the disposable kind cluster named `k8s-day01` using its setup commands.

## Practice

```bash
kubectl config get-contexts
kubectl config current-context
kubectl --context kind-k8s-day01 cluster-info
kubectl --context kind-k8s-day01 get nodes -o wide
kubectl --context kind-k8s-day01 get namespaces
kubectl --context kind-k8s-day01 -n k8s-day01 get pods -o wide
```

Context means the combination of cluster, user and default namespace. Explicit context and namespace flags help prevent running commands against the wrong target.

From the repository root, run the read-only inspection helper:

```bash
bash Day-02/inspect-kind.sh kind-k8s-day01
```

It rejects other context names and never changes kubeconfig, creates resources or deletes anything. If the cluster is unavailable, check Docker and `kind get clusters`. If the namespace is missing because you cleaned up Day 01, rerun its setup before inspecting pods.

## Interview revision
- How does kubectl select a cluster? Kubeconfig context or explicit context flag.
- What is the difference between a node and namespace? Node is a worker machine; namespace logically scopes resources.
- What does `-o wide` show? Additional resource columns such as pod IP and node.

## Checklist
- [ ] Identify cluster context and namespace.
- [ ] Inspect nodes and pods without modifying resources.
- [ ] Explain why explicit context is important.
