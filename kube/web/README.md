Create the namespace and install the web assets:
```
kubectl create ns web
kubectl -n web create secret generic antipodes --from-literal=SECRET_KEY_BASE=$(openssl rand -hex 64)
helm upgrade --install --namespace web web .
```

Note: relies on CRDs from `../ssl`!

Antipodes is published to `ghcr.io/pluies/antipodes:latest` by its GitHub Action.
To pick up a new build:
```
kubectl -n web rollout restart deployment/antipodes
```
