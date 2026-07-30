module "compartment" {

  source = "./modules/compartment"

  parent_compartment_id = var.tenancy_ocid

  compartment_name = local.compartment_name

  description = "${upper(var.environment)} Environment"

}