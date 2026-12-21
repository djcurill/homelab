# traefik

Traefik helm chart is built in with k3s. To modify traefik resources, we must use `HelmChartConfig` CRDs that modify the existing helm chart values. The `metadata.name` must match the helm chart name exactly for values to overwritten correctly.

## Add MetalLB Loadbalancer

We can annotate an existing service so that metal lb assigns the load balancer an existing ipv4 address. The address is selected from a pool defined in our metallb deployment.

```yaml
apiVersion: helm.cattle.io/v1
kind: HelmChartConfig
metadata:
    name: traefik # matches the helm chart name
spec:
    valuesContent: # overwrite any existing values.yml for traefik helm chart
        service:
            annotations:
                metallb.io/loadBalancerIPs: 192.168.1.200
```
