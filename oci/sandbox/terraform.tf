terraform {
  required_version = ">= 1.0"
  required_providers {
    oci = {
      source  = "oracle/oci"
      version = ">= 5.0"
    }
    onepassword = {
      source  = "1Password/onepassword"
      version = "~> 3.0"
    }
  }

  backend "kubernetes" {
    secret_suffix = "oci-sandbox-state"
    namespace     = "terraform"
    config_path    = "~/.kube/config"
  }

  # cloud {
  #   organization = "bkonicek-personal"
  #   workspaces {
  #     name = "oci-sandbox"
  #   }
  #   hostname = "app.terraform.io"
  # }
}
