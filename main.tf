module "compartment" {

  source = "./modules/compartment"

  parent_compartment_id = var.tenancy_ocid

  compartment_name = local.compartment_name

  description = "${upper(var.environment)} Environment"

}

module "iam" {

  source = "./modules/iam"

  tenancy_ocid  = var.tenancy_ocid
  compartment_id = module.compartment.id
  environment    = var.environment
  user_ocid      = var.user_ocid

}