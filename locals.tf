locals {

  default_tags = {

    Project     = var.project_name
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Environment = upper(var.environment)

  }

  # Naming Convention

  compartment_name = "compartment-${var.environment}"

  vcn_name = "vcn-${var.environment}"

  subnet_name = "subnet-${var.environment}"

  nsg_name = "nsg-${var.environment}"

  route_table_name = "rt-${var.environment}"

  internet_gateway_name = "igw-${var.environment}"

  security_list_name = "sl-${var.environment}"

  storage_name = "storage-${var.environment}"

  vault_name = "vault-${var.environment}"

  bastion_name = "bastion-${var.environment}"

  instance_name = "vm-${var.environment}-01"

  bucket_name = "bucket-${var.environment}"

}