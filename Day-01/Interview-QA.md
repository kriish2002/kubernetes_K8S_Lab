# Day 01 — Kubernetes Interview Questions and Answers

Short English answer first, then easy Hinglish.

### 1. What is Kubernetes?
**Answer:** Kubernetes is an open-source platform for automating the deployment, scaling, and management of containerized applications.

**Hinglish:** Containers ko cluster par manage aur recover karne ke liye.

### 2. What is a cluster?
**Answer:** A cluster consists of the Kubernetes control plane and nodes that run workloads.

**Hinglish:** Multiple machines ka managed group.

### 3. What is a Pod?
**Answer:** A Pod is Kubernetes' smallest deployable unit and can contain one or more tightly coupled containers.

**Hinglish:** Container directly nahi, mostly Pod ke andar run hota hai.

### 4. What is the control plane?
**Answer:** The control plane manages cluster state through the API server, datastore, scheduler, and controllers.

### 5. What does kube-apiserver do?
**Answer:** It is the entry point for the Kubernetes API and handles requests for cluster resources.

### 6. What is etcd?
**Answer:** etcd is a highly available key-value datastore used for Kubernetes cluster state.

### 7. What does the scheduler do?
**Answer:** It assigns unscheduled Pods to suitable nodes based on constraints and available resources.

### 8. What is a kubelet?
**Answer:** A kubelet runs on each node to ensure the Pod's containers are running as specified.

### 9. Docker vs Kubernetes?
**Answer:** Docker tools help build and run containers; Kubernetes orchestrates containerized workloads across a cluster.

### 10. What is desired state?
**Answer:** Desired state is the configuration you declare; Kubernetes controllers continuously reconcile actual state toward it.

### 11. What is a Deployment?
**Answer:** A Deployment manages replicated Pods and supports declarative rollout and rollback of stateless applications.

### 12. What is a Service?
**Answer:** A Service provides a stable network abstraction for a set of selected Pods.

### 13. Why not use Pod IP addresses directly?
**Answer:** Pod IPs can change when Pods are replaced; Services provide stable access and discovery.

### 14. What happens if a Pod is deleted?
**Answer:** If it is managed by a ReplicaSet/Deployment, the controller creates a replacement to restore the requested replica count.

### 15. Pod stuck in Pending: first commands?
**Answer:** `kubectl get pods`, `kubectl describe pod <name>`, `kubectl get nodes` and inspect events for scheduling failures.

### 16. ImagePullBackOff troubleshooting?
**Answer:** Inspect pod events, image name/tag, registry connectivity and pull authorization.

### 17. CrashLoopBackOff troubleshooting?
**Answer:** Check `kubectl logs <pod> --previous`, pod events, entrypoint and application configuration.

### 18. What is a Namespace?
**Answer:** A namespace organizes namespaced API resources within a cluster; it is not a strong security boundary by itself.

### 19. What is kind?
**Answer:** kind runs local Kubernetes clusters using containerized Kubernetes nodes, commonly with Docker.

### 20. How do you verify deployment success?
**Answer:** Check rollout status, desired/ready replicas, Pod readiness, service endpoints, and an actual application response.

## Real-world scenario

**Interviewer:** "Your app should have two Nginx pods, but only one is Ready. What will you do?"

**Speakable answer:** "I will check deployment and pod status, inspect events with describe, review container logs and readiness failures, then verify node resources and image availability. After fixing the root cause, I will confirm both replicas are Ready and test the service response."
