variable "tenancy_ocid" {

  description = "OCI Tenancy OCID"
  type        = string

}

variable "user_ocid" {

  description = "OCI User OCID"
  type        = string

}

variable "fingerprint" {

  description = "API Key Fingerprint"
  type        = string

}

variable "private_key_path" {

  description = "Path da chave privada"
  type        = string

}

variable "region" {

  description = "Região OCI"
  type        = string

}

variable "project_name" {

  description = "Nome do projeto"
  type        = string
  default     = "terraform-oci-infrastructure"

}

variable "owner" {

  description = "Responsável pelo projeto"
  type        = string

}

variable "environment" {

  description = "Ambiente (dev, test ou prod)"
  type        = string

}

variable "vcn_cidr_block" {

  description = "Bloco CIDR da VCN"
  type        = string

}

variable "subnet_cidr_block" {

  description = "Bloco CIDR da Subnet"
  type        = string

}

variable "instance_shape" {

  description = "OCI Compute Shape"

  type = string

}

variable "boot_volume_size" {

  description = "Boot Volume Size"

  type = number

}

variable "bucket_name" {

  description = "Bucket Name"

  type = string

}

variable "architecture_file" {

  description = "Architecture Image"

  type = string

}