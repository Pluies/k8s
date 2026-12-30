resource "kubernetes_namespace_v1" "web" {
  metadata {
    name = "web"
  }
}

resource "random_bytes" "antipodes_secret_key_base" {
  length = 64
}

resource "kubernetes_secret_v1" "antipodes_rails" {
  metadata {
    name      = "antipodes-rails-secret"
    namespace = kubernetes_namespace_v1.web.metadata[0].name
  }

  data = {
    SECRET_KEY_BASE = random_bytes.antipodes_secret_key_base.hex
  }
}

resource "helm_release" "web" {
  name      = "web"
  namespace = kubernetes_namespace_v1.web.metadata[0].name
  chart     = "${path.module}/../kube/web"

  values = [yamlencode({
    chartHash = local.chart_hashes["web"]
    antipodes = {
      "rails_secret_name" = kubernetes_secret_v1.antipodes_rails.metadata[0].name
    }
  })]

  depends_on = [
    helm_release.cert_manager,
    helm_release.envoy_gateway,
  ]
}
