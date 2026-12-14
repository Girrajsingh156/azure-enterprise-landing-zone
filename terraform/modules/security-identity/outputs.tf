output "key_vault_id" {
  value       = azurerm_key_vault.core.id
  description = "Key Vault resource ID."
}

output "key_vault_uri" {
  value       = azurerm_key_vault.core.vault_uri
  description = "Key Vault URI."
}

output "managed_identity_id" {
  value       = azurerm_user_assigned_identity.workload.id
  description = "User-Assigned Managed Identity resource ID."
}

output "managed_identity_principal_id" {
  value       = azurerm_user_assigned_identity.workload.principal_id
  description = "User-Assigned Managed Identity principal ID."
}
