# Uploaded images for the group-wishlist app. The app talks to Object Storage through the
# S3-compatibility API, which authenticates with a Customer Secret Key and can't use the
# instance principal the OKE nodes rely on, so a dedicated IAM user is needed. Its policy is
# scoped to this bucket only; it cannot reach the CNPG backups or the general backups bucket.

resource "oci_objectstorage_bucket" "group_wishlist_uploads" {
  compartment_id = var.compartment_id
  namespace      = data.oci_objectstorage_namespace.ns.namespace
  name           = "sandbox-oci-bk-group-wishlist-uploads"
  access_type    = "NoPublicAccess"
  # OCI can't return a bucket to "Disabled" once versioning has been enabled; "Suspended" stops
  # new versions from being created.
  versioning = "Suspended"
}

# Clears out the versions that were created while versioning was enabled so they don't keep
# counting against the free-tier storage allowance. Once they have aged out this rule is a no-op.
resource "oci_objectstorage_object_lifecycle_policy" "group_wishlist_uploads_lifecycle" {
  depends_on = [oci_identity_policy.objectstorage_lifecycle_service]

  namespace = data.oci_objectstorage_namespace.ns.namespace
  bucket    = oci_objectstorage_bucket.group_wishlist_uploads.name

  rules {
    name        = "expire-previous-versions"
    action      = "DELETE"
    target      = "previous-object-versions"
    time_amount = 30
    time_unit   = "DAYS"
    is_enabled  = true
  }
}

resource "oci_identity_user" "group_wishlist_uploads" {
  compartment_id = var.compartment_id
  name           = "group-wishlist-uploads"
  description    = "Service user for group-wishlist image uploads via the S3 API"
  # Identity domains require a primary email on every user, even service users.
  email = var.group_wishlist_uploads_user_email
}

# Service user: allow it to hold a Customer Secret Key and nothing else (no console login, etc.)
resource "oci_identity_user_capabilities_management" "group_wishlist_uploads" {
  user_id                      = oci_identity_user.group_wishlist_uploads.id
  can_use_api_keys             = false
  can_use_auth_tokens          = false
  can_use_console_password     = false
  can_use_customer_secret_keys = true
  can_use_smtp_credentials     = false
}

resource "oci_identity_group" "group_wishlist_uploads" {
  compartment_id = var.compartment_id
  name           = "group-wishlist-uploads"
  description    = "Users allowed to read and write the group-wishlist uploads bucket"
}

resource "oci_identity_user_group_membership" "group_wishlist_uploads" {
  user_id  = oci_identity_user.group_wishlist_uploads.id
  group_id = oci_identity_group.group_wishlist_uploads.id
}

resource "oci_identity_policy" "group_wishlist_uploads_bucket_access" {
  compartment_id = var.compartment_id
  description    = "Allow the group-wishlist-uploads group to read and write objects in the uploads bucket"
  name           = "group-wishlist-uploads-bucket-access"
  statements = [
    "Allow group ${oci_identity_group.group_wishlist_uploads.name} to read buckets in compartment id ${var.compartment_id} where target.bucket.name='${oci_objectstorage_bucket.group_wishlist_uploads.name}'",
    # "manage objects" is required for OBJECT_CREATE and OBJECT_DELETE (the app removes the
    # previous object when an image is re-uploaded with a different type); "use" only covers
    # overwrites. Scoped to this one bucket.
    "Allow group ${oci_identity_group.group_wishlist_uploads.name} to manage objects in compartment id ${var.compartment_id} where target.bucket.name='${oci_objectstorage_bucket.group_wishlist_uploads.name}'",
  ]
}

resource "oci_identity_customer_secret_key" "group_wishlist_uploads" {
  user_id      = oci_identity_user.group_wishlist_uploads.id
  display_name = "group-wishlist-uploads-s3"
}

# Hands the S3 credentials off to 1Password so they never appear in outputs.
resource "onepassword_item" "group_wishlist_uploads_oci" {
  vault    = data.onepassword_vault.homelab.uuid
  title    = "group-wishlist-uploads-oci"
  category = "secure_note"

  section_map = {
    credentials = {
      field_map = {
        ACCESS_KEY_ID = {
          type  = "STRING"
          value = oci_identity_customer_secret_key.group_wishlist_uploads.id
        }
        ACCESS_SECRET_KEY = {
          type  = "CONCEALED"
          value = oci_identity_customer_secret_key.group_wishlist_uploads.key
        }
      }
    }
  }
}
