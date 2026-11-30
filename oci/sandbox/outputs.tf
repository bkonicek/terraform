output "k8s-cluster-id" {
  value = oci_containerengine_cluster.k8s_cluster.id
}

output "public_subnet_id" {
  value = oci_core_subnet.vcn_public_subnet.id
}

output "node_pool_id" {
  value = oci_containerengine_node_pool.k8s_arm_node_pool.id
}

output "cnpg_backups_bucket_name" {
  value = oci_objectstorage_bucket.cnpg_backups.name
}

output "objectstorage_namespace" {
  description = "OCI Object Storage namespace, used in the S3 endpoint"
  value       = data.oci_objectstorage_namespace.ns.namespace
}

output "cnpg_backups_s3_endpoint" {
  description = "S3-compatible endpoint URL for the barman-cloud ObjectStore (region is var.region)"
  value       = "https://${data.oci_objectstorage_namespace.ns.namespace}.compat.objectstorage.${var.region}.oraclecloud.com"
}

output "group_wishlist_uploads_bucket_name" {
  value = oci_objectstorage_bucket.group_wishlist_uploads.name
}

output "objectstorage_s3_endpoint" {
  description = "S3-compatible endpoint URL for Object Storage (region is var.region)"
  value       = "https://${data.oci_objectstorage_namespace.ns.namespace}.compat.objectstorage.${var.region}.oraclecloud.com"
}
