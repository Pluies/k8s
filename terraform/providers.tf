# Configure the Google provider
# For auth, the provider can either use the system-wide google auth, or
# a Service Account's JSON auth via:
#   export GOOGLE_APPLICATION_CREDENTIALS={{path}}
provider "google" {
  project = var.project
  region  = "europe-west1"
}

# Configure the Kubernetes and Helm providers to talk to our GKE cluster, reusing
# the Google provider's credentials
data "google_client_config" "current" {}

provider "kubernetes" {
  host                   = "https://${google_container_cluster.cluster.endpoint}"
  token                  = data.google_client_config.current.access_token
  cluster_ca_certificate = base64decode(google_container_cluster.cluster.master_auth[0].cluster_ca_certificate)
}

provider "helm" {
  kubernetes = {
    host                   = "https://${google_container_cluster.cluster.endpoint}"
    token                  = data.google_client_config.current.access_token
    cluster_ca_certificate = base64decode(google_container_cluster.cluster.master_auth[0].cluster_ca_certificate)
  }
}
