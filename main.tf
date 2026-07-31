module "compartment" {

  source = "./modules/compartment"

  parent_compartment_id = var.tenancy_ocid

  compartment_name = local.compartment_name

  description = "${upper(var.environment)} Environment"

}

module "iam" {

  source = "./modules/iam"

  tenancy_ocid   = var.tenancy_ocid
  compartment_id = module.compartment.id
  environment    = var.environment
  user_ocid      = var.user_ocid

}

module "network" {

  source = "./modules/network"

  compartment_id = module.compartment.id

  environment = var.environment

  vcn_cidr_block = var.vcn_cidr_block

  subnet_cidr_block = var.subnet_cidr_block

}

module "compute" {

  source = "./modules/compute"

  tenancy_ocid = var.tenancy_ocid

  compartment_id = module.compartment.id

  subnet_id = module.network.subnet_id

  environment = var.environment

  ssh_public_key = file("C:/Users/Usuário/.ssh/id_rsa.pub")

  instance_shape = var.instance_shape

  boot_volume_size = var.boot_volume_size

}

module "storage" {

  source = "./modules/storage"

  tenancy_ocid = var.tenancy_ocid

  compartment_id = module.compartment.id

  environment = var.environment

  bucket_name = var.bucket_name

  file_name = "architecture.png"

  file_path = var.architecture_file

}