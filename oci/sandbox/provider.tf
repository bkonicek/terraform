provider "oci" {
  region       = var.region
  tenancy_ocid = var.compartment_id
}

# Authenticates with a 1Password service account. The token is read from the
# OP_SERVICE_ACCOUNT_TOKEN environment variable (set as a sensitive variable on the
# oci-sandbox Terraform Cloud workspace).
provider "onepassword" {}
