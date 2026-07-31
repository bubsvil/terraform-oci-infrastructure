output "compartment_id" {

  description = "Compartment ID"

  value = module.compartment.id

}

output "compartment_name" {

  description = "Compartment Name"

  value = module.compartment.name

}

output "developers_group_id" {

  value = module.iam.group_id

}

output "developers_policy_id" {

  value = module.iam.policy_id

}

output "vcn_id" {

  value = module.network.vcn_id

}

output "subnet_id" {

  value = module.network.subnet_id

}

output "instance_id" {

  value = module.compute.instance_id

}

output "public_ip" {

  value = module.compute.public_ip

}

output "private_ip" {

  value = module.compute.private_ip

}

output "bucket_name" {

  value = module.storage.bucket_name

}

output "bucket_namespace" {

  value = module.storage.bucket_namespace

}

output "uploaded_object" {

  value = module.storage.object_name

}