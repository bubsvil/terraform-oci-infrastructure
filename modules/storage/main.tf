data "oci_objectstorage_namespace" "this" {

  compartment_id = var.tenancy_ocid

}

resource "oci_objectstorage_bucket" "this" {

  compartment_id = var.compartment_id

  namespace = data.oci_objectstorage_namespace.this.namespace

  name = var.bucket_name

  storage_tier = "Standard"

  access_type = "NoPublicAccess"

  versioning = "Disabled"

}

resource "oci_objectstorage_object" "architecture" {

  namespace = data.oci_objectstorage_namespace.this.namespace

  bucket = oci_objectstorage_bucket.this.name

  object = var.file_name

  source = var.file_path

}