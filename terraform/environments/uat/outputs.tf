output "spoke_vnet_id" {
  value = module.network.spoke_vnet_id
}

output "key_vault_uri" {
  value = module.security.key_vault_uri
}

output "managed_identity_id" {
  value = module.security.managed_identity_id
}
