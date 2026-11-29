# Backups for the CloudNativePG operator (barman-cloud plugin). The plugin talks to Object
# Storage through the S3-compatibility API, which authenticates with a Customer Secret Key and
# can't use the instance principal that the OKE nodes rely on, so a dedicated IAM user is needed.

resource "oci_objectstorage_bucket" "cnpg_backups" {
  compartment_id = var.compartment_id
  namespace      = data.oci_objectstorage_namespace.ns.namespace
  name           = "sandbox-oci-bk-cnpg-backups"
  access_type    = "NoPublicAccess"
  versioning     = "Disabled"
}

# Deliberately no oci_objectstorage_object_lifecycle_policy for this bucket: a delete rule could
# remove base backups that WAL replay still needs. Retention is handled by the barman-cloud
# plugin's own retentionPolicy instead.

resource "oci_identity_user" "cnpg_backups" {
  compartment_id = var.compartment_id
  name           = "cnpg-backups"
  description    = "Service user for CloudNativePG barman-cloud backups via the S3 API"
  # Identity domains require a primary email on every user, even service users.
  email = var.cnpg_backups_user_email
}

# Service user: allow it to hold a Customer Secret Key and nothing else (no console login, etc.)
resource "oci_identity_user_capabilities_management" "cnpg_backups" {
  user_id                      = oci_identity_user.cnpg_backups.id
  can_use_api_keys             = false
  can_use_auth_tokens          = false
  can_use_console_password     = false
  can_use_customer_secret_keys = true
  can_use_smtp_credentials     = false
}

resource "oci_identity_group" "cnpg_backups" {
  compartment_id = var.compartment_id
  name           = "cnpg-backups"
  description    = "Users allowed to read and write the CloudNativePG backups bucket"
}

resource "oci_identity_user_group_membership" "cnpg_backups" {
  user_id  = oci_identity_user.cnpg_backups.id
  group_id = oci_identity_group.cnpg_backups.id
}

resource "oci_identity_policy" "cnpg_backups_bucket_access" {
  compartment_id = var.compartment_id
  description    = "Allow the cnpg-backups group to read and write objects in the CNPG backups bucket"
  name           = "cnpg-backups-bucket-access"
  statements = [
    "Allow group ${oci_identity_group.cnpg_backups.name} to read buckets in compartment id ${var.compartment_id} where target.bucket.name='${oci_objectstorage_bucket.cnpg_backups.name}'",
    # "manage objects" is required for OBJECT_CREATE and OBJECT_DELETE (plugin retention
    # cleanup); "use" only covers overwrites. Scoped to this one bucket.
    "Allow group ${oci_identity_group.cnpg_backups.name} to manage objects in compartment id ${var.compartment_id} where target.bucket.name='${oci_objectstorage_bucket.cnpg_backups.name}'",
  ]
}

resource "oci_identity_customer_secret_key" "cnpg_backups" {
  user_id      = oci_identity_user.cnpg_backups.id
  display_name = "cnpg-backups-barman-cloud"
}

data "onepassword_vault" "homelab" {
  name = "Homelab"
}

# Hands the S3 credentials off to 1Password so they never appear in outputs.
resource "onepassword_item" "cnpg_backups_oci" {
  vault    = data.onepassword_vault.homelab.uuid
  title    = "cnpg-backups-oci"
  category = "secure_note"

  section_map = {
    credentials = {
      field_map = {
        ACCESS_KEY_ID = {
          type  = "STRING"
          value = oci_identity_customer_secret_key.cnpg_backups.id
        }
        ACCESS_SECRET_KEY = {
          type  = "CONCEALED"
          value = oci_identity_customer_secret_key.cnpg_backups.key
        }
      }
    }
  }
}
