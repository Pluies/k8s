Installed by Terraform, see `terraform/web.tf`.

Note: relies on the CRDs installed by `terraform/envoy-gateway.tf`, and on the namespace and secret in
`terraform/web.tf`.

Antipodes is published to `ghcr.io/pluies/antipodes:latest` by its GitHub Action.
To pick up a new build:
```
kubectl -n web rollout restart deployment/antipodes
```
