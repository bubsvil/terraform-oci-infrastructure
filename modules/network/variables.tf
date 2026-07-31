variable "compartment_id" {

  description = "Compartment OCID"

  type = string

}

variable "environment" {

  description = "Environment"

  type = string

}

variable "vcn_cidr_block" {

  description = "VCN CIDR"

  type = string

}

variable "subnet_cidr_block" {

  description = "Subnet CIDR"

  type = string

}