# MetalLb

MetalLb is a load balancer implementation for bare metal kubernetes clusters. Normally, k8s clusters on cloud managed services have controllers built in so that when you create a loadbalancer resource, it will automatically assign the resource an external IP. MetalLb does just that, but for self hosted clusters on bare metal servers.

## Setup

Add the repo:

```bash
helm repo add metallb https://metallb.github.io/metallb
```

After adding the repo, we can install with:

```bash
helm install metallb metallb/metallb -n metallb-system --create-namespace -f values.yml
```
