variable "tenancy_ocid" {

  description = "OCI Tenancy OCID"

  type = string

}

variable "compartment_id" {

  description = "Compartment OCID"

  type = string

}

variable "subnet_id" {

  description = "Subnet OCID"

  type = string

}

variable "environment" {

  description = "Environment"

  type = string

}

variable "ssh_public_key" {

  description = "SSH Public Key"

  type = string

}

variable "instance_shape" {

  description = "OCI Compute Shape"

  type = string

}

variable "boot_volume_size" {

  description = "Boot Volume Size (GB)"

  type = number

}