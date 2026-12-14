output "spoke_vnet_id" {
  value       = azurerm_virtual_network.spoke.id
  description = "Resource ID of the Spoke VNet."
}

output "spoke_subnet_ids" {
  value       = { for k, s in azurerm_subnet.spoke_subnets : k => s.id }
  description = "Map of Spoke subnet names to IDs."
}

output "hub_vnet_id" {
  value       = var.create_hub ? azurerm_virtual_network.hub[0].id : null
  description = "Resource ID of the Hub VNet when created."
}
