resource "oci_identity_compartment" "this" {

  compartment_id = var.parent_compartment_id

  name = var.compartment_name

  description = var.description

  enable_delete = true

}