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