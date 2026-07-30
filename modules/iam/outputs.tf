output "group_id" {

  value = oci_identity_group.developers.id

}

output "policy_id" {

  value = oci_identity_policy.developers_policy.id

}