# Setup k0s Kubernetes

## Install k0s

To install k0s on your VPS, you should use [k0sctl](https://github.com/k0sproject/k0sctl).

```bash
go install github.com/k0sproject/k0sctl@latest

k0sctl apply --config k0sctl.yaml

k0sctl kubeconfig > kubeconfig

kubectl annotate node <node-name> k0sproject.io/node-ip-external=<external IP>

kubectl taint nodes <node-name> node-role.kubernetes.io/control-plane:NoSchedule-
```

The `k0sctl.yaml` file was initialized with the following command:

```bash
k0sctl init --k0s > k0sctl.yaml
```

> [!Warning]
> ETCD peer address must be set to the external IP of the VPS. During the upgrade, it might be set to Cilium CNI IP, which will break the cluster.
> Make sure to set the `storage.etcd.peerAddress` field in the `/etc/k0s/k0s.yaml` file to the external IP of the VPS.

## Configure CNI and ArgoCD

1. Install Cilium CNI:

```bash
helm repo add cilium https://helm.cilium.io/
helm install cilium cilium/cilium -f ../applications/cilium/values.yaml --namespace kube-system
```

2. Install ArgoCD:

```bash
helm repo add argo https://argoproj.github.io/argo-helm
helm install argocd argo/argo-cd -f ../applications/argocd/values.yaml --create-namespace --namespace argocd
```

3. Apply the ArgoCD Application manifest:

```bash
kubectl apply -f ../applications/argocd-apps/root-app.yaml
```
