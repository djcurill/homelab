# External Secrets Operator

External Secrets Operator (ESO) integrates third-party secrets management solutions, such as AWS Secrets Manager, with Kubernetes. Kubernetes Secrets are created through ExternalSecret custom resources, which sync with the external credential store. When a secret changes in the store, ESO applies the change to the corresponding Kubernetes Secret.

## Setup

```bash
helm repo add external-secrets https://charts.external-secrets.io

helm install external-secrets external-secrets/external-secrets -f values.yml
```
