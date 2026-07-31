#VCN

resource "oci_core_vcn" "this" {

  compartment_id = var.compartment_id

  display_name = "vcn-${var.environment}"

  cidr_blocks = [

    var.vcn_cidr_block

  ]

  dns_label = "vcn${var.environment}"

}

#SUBNET

resource "oci_core_subnet" "this" {

  compartment_id = var.compartment_id

  vcn_id = oci_core_vcn.this.id

  display_name = "subnet-${var.environment}"

  cidr_block = var.subnet_cidr_block

  dns_label = "subnet${var.environment}"

}