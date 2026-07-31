# Availability Domain

data "oci_identity_availability_domains" "ads" {

  compartment_id = var.tenancy_ocid

}


# SO - Oracle Linux Image


data "oci_core_images" "oracle_linux" {

  compartment_id = var.compartment_id

  operating_system = "Oracle Linux"

  operating_system_version = "9"

  shape = var.instance_shape

  state = "AVAILABLE"

  sort_by = "TIMECREATED"

  sort_order = "DESC"

}


# Compute Instance - VM


resource "oci_core_instance" "this" {

  availability_domain = data.oci_identity_availability_domains.ads.availability_domains[0].name

  compartment_id = var.compartment_id

  display_name = "vm-${var.environment}-01"

  shape = var.instance_shape

  create_vnic_details {

    subnet_id = var.subnet_id

    assign_public_ip = true

    display_name = "vnic-${var.environment}"

  }

  source_details {

    source_type = "image"

    source_id = data.oci_core_images.oracle_linux.images[0].id

    boot_volume_size_in_gbs = var.boot_volume_size

  }

  metadata = {

    ssh_authorized_keys = var.ssh_public_key

  }

  availability_config {

    is_live_migration_preferred = false

    recovery_action = "RESTORE_INSTANCE"

  }

  instance_options {

    are_legacy_imds_endpoints_disabled = true

  }

  }

