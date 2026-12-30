resource "kubernetes_namespace_v1" "cert_manager" {
  metadata {
    name = "cert-manager"
  }
}

resource "helm_release" "cert_manager_crds" {
  name      = "cert-manager-crds"
  namespace = kubernetes_namespace_v1.cert_manager.metadata[0].name
  chart     = "${path.module}/../kube/cert-manager-crds"

  values = [yamlencode({
    chartHash = local.chart_hashes["cert-manager-crds"]
  })]
}

resource "helm_release" "cert_manager" {
  name              = "cert-manager"
  namespace         = kubernetes_namespace_v1.cert_manager.metadata[0].name
  chart             = "${path.module}/../kube/ssl"
  dependency_update = true

  values = [yamlencode({
    chartHash = local.chart_hashes["ssl"]
  })]

  depends_on = [
    helm_release.cert_manager_crds,
    # cert-manager only looks for the Gateway API's CRDs when it starts
    helm_release.envoy_gateway,
  ]
}
