resource "kubernetes_namespace_v1" "dns" {
  metadata {
    name = "dns"
  }
}

resource "helm_release" "dns" {
  name      = "dns"
  namespace = kubernetes_namespace_v1.dns.metadata[0].name
  chart     = "${path.module}/../kube/dns"

  values = [yamlencode({
    chartHash = local.chart_hashes["dns"]
  })]
}

