resource "kubernetes_namespace_v1" "envoy_gateway" {
  metadata {
    name = "envoy-gateway-system"
  }
}

# Envoy Gateway's controller
# It installs the Gateway API CRDs, but Helm won't upgrade them. When updating, apply the new ones
# first, see https://gateway.envoyproxy.io/docs/install/install-helm/
resource "helm_release" "envoy_gateway" {
  name       = "envoy-gateway"
  namespace  = kubernetes_namespace_v1.envoy_gateway.metadata[0].name
  repository = "oci://docker.io/envoyproxy"
  chart      = "gateway-helm"
  version    = "1.10.1"

  values = [yamlencode({
    deployment = {
      envoyGateway = {
        resources = {
          limits   = { memory = "128Mi" }
          requests = { cpu = "50m", memory = "64Mi" }
        }
      }
    }
    # We run on a single AZ
    topologyInjector = { enabled = false }
  })]
}
