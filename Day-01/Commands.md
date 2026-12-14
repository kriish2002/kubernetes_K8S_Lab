# Day 01 — kubectl and kind Commands With Meaning

> Run against the local lab context `kind-k8s-day01`. Use `--context` to avoid accidentally touching another cluster.

| Command | Meaning |
|---|---|
| `docker info` | Confirm Docker daemon is responding |
| `kind version` | Print installed kind version |
| `kubectl version --client` | Show kubectl client version |
| `kind create cluster --name k8s-day01` | Create local single-control-plane kind cluster |
| `kubectl config get-contexts` | Show configured clusters/contexts |
| `kubectl config current-context` | Show current default context |
| `kubectl --context kind-k8s-day01 get nodes` | List cluster nodes |
| `kubectl --context kind-k8s-day01 get pods -A` | All namespace pods |
| `kubectl --context kind-k8s-day01 get namespaces` | List namespaces |
| `kubectl --context kind-k8s-day01 apply -f <file>` | Declaratively apply resource YAML |
| `kubectl --context kind-k8s-day01 -n k8s-day01 get pods -o wide` | Pod IP, node and status |
| `kubectl --context kind-k8s-day01 -n k8s-day01 describe pod <name>` | Pod config and event history |
| `kubectl --context kind-k8s-day01 -n k8s-day01 logs <pod-name>` | Application container logs |
| `kubectl --context kind-k8s-day01 -n k8s-day01 get deployment nginx` | Desired/ready replica state |
| `kubectl --context kind-k8s-day01 -n k8s-day01 rollout status deploy/nginx` | Wait for Deployment rollout |
| `kubectl --context kind-k8s-day01 -n k8s-day01 scale deploy/nginx --replicas=3` | Change desired replicas |
| `kubectl --context kind-k8s-day01 -n k8s-day01 port-forward service/nginx 8080:80` | Forward localhost:8080 to service:80 |
| `kubectl --context kind-k8s-day01 -n k8s-day01 get events --sort-by=.lastTimestamp` | Newest relevant event diagnostics |
| `kind delete cluster --name k8s-day01` | Delete the disposable cluster |

## Useful diagnostics

```bash
kubectl config get-contexts
kubectl --context kind-k8s-day01 -n k8s-day01 get pods
kubectl --context kind-k8s-day01 -n k8s-day01 describe deployment nginx
kubectl --context kind-k8s-day01 -n k8s-day01 get events --sort-by=.lastTimestamp
kubectl --context kind-k8s-day01 -n k8s-day01 logs deployment/nginx
```

## Powershell tips

Commands above work from a PowerShell terminal with the correct tools installed. To test the forwarded endpoint from a **second** PowerShell window:

```powershell
Invoke-WebRequest http://localhost:8080
```

With curl in Bash:

```bash
curl -I http://localhost:8080
```

**Expected:** an HTTP success response when Nginx is running and the port-forward terminal is still open. If port 8080 is occupied, use `9090:80` and browse http://localhost:9090.
