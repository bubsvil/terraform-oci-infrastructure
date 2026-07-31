variable "tenancy_ocid" {

  description = "OCI Tenancy"

  type = string

}

variable "compartment_id" {

  description = "Compartment onde a Policy será aplicada"

  type = string

}

variable "user_ocid" {

  description = "Usuário"
  type        = string

}

variable "environment" {

  type = string

}