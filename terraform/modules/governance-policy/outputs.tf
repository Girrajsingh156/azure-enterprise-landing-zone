output "enforced_policy_names" {
  value       = [for p in azurerm_resource_group_policy_assignment.mandatory_tags : p.name]
  description = "Names of applied Azure Policy tag assignments."
}
