output "bucket_name" {

  value = oci_objectstorage_bucket.this.name

}

output "bucket_namespace" {

  value = data.oci_objectstorage_namespace.this.namespace

}

output "object_name" {

  value = oci_objectstorage_object.architecture.object

}