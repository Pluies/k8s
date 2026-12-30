terraform {
  backend "gcs" {
    prefix = "terraform/tfstate.json"
  }
  required_providers {
    google = {
      source = "hashicorp/google"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 3.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 3.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
  required_version = ">= 1.7"
}
