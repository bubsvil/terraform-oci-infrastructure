resource "oci_identity_group" "developers" {

  compartment_id = var.tenancy_ocid

  name = "developers"

  description = "Developers Group"

}

resource "oci_identity_user_group_membership" "developers" {

  user_id  = var.user_ocid
  group_id = oci_identity_group.developers.id

}

resource "oci_identity_policy" "developers_policy" {

  compartment_id = var.tenancy_ocid

  name        = "developers-policy-${var.environment}"
  description = "Least Privilege Policy for Developers"

  statements = [

    # Compartments
    "Allow group developers to inspect compartments in tenancy",

    # Networking
    "Allow group developers to manage virtual-network-family in compartment compartment-${var.environment}",

    # Compute
    "Allow group developers to manage instance-family in compartment compartment-${var.environment}",

    # Block Volumes
    "Allow group developers to manage volume-family in compartment compartment-${var.environment}",

    # Imagens
    "Allow group developers to read app-catalog-listing in tenancy",

    # Monitoramento
    "Allow group developers to read metrics in tenancy"

  ]

}