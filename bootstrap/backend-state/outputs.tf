output "tfstate_resource_group" {
  value       = azurerm_resource_group.tfstate.name
  description = "Resource group hosting the remote state storage account."
}

output "tfstate_storage_account" {
  value       = azurerm_storage_account.tfstate.name
  description = "Storage account name for Terraform backend configuration."
}

output "tfstate_container" {
  value       = azurerm_storage_container.tfstate.name
  description = "Blob container name for Terraform state files."
}
