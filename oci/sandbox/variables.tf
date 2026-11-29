variable "region" {
  type    = string
  default = "us-ashburn-1"
}

variable "compartment_id" {
  type    = string
  default = "ocid1.tenancy.oc1..aaaaaaaagrijaszt6hht7kcyfsjbgax6d4kigppo234qrs2f6ftp5k7nlocq"
}

variable "k8s_version" {
  type    = string
  default = "v1.36.1"
}

variable "arm_node_shape" {
  type    = string
  default = "VM.Standard.A1.Flex"
}

variable "x86_node_shape" {
  type    = string
  default = "VM.Standard.E2.1.Micro"
}

variable "cnpg_backups_user_email" {
  description = "Primary email for the cnpg-backups service user (required by identity domains)"
  type        = string
  default     = "ben.konicek+cnpg-backups@gmail.com"
}

variable "group_wishlist_uploads_user_email" {
  description = "Primary email for the group-wishlist-uploads service user (required by identity domains)"
  type        = string
  default     = "ben.konicek+group-wishlist-uploads@gmail.com"
}
