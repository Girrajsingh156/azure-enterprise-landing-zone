variable "environment" {
  type        = string
  description = "Target environment name (dev, uat, prod)."
}

variable "location" {
  type        = string
  description = "Azure region."
}

variable "resource_group_name" {
  type        = string
  description = "Target Resource Group name."
}

variable "create_hub" {
  type        = bool
  description = "Whether to provision Hub VNet and peering in this deployment."
  default     = true
}

variable "hub_address_space" {
  type        = string
  description = "Hub VNet CIDR."
  default     = "10.0.0.0/16"
}

variable "hub_subnets" {
  type        = map(string)
  description = "Map of Hub subnet names to CIDR prefixes."
  default = {
    AzureFirewallSubnet = "10.0.1.0/26"
    AzureBastionSubnet  = "10.0.2.0/26"
    GatewaySubnet       = "10.0.3.0/27"
  }
}

variable "spoke_address_space" {
  type        = string
  description = "Spoke VNet CIDR."
}

variable "spoke_subnets" {
  type        = map(string)
  description = "Map of Spoke subnet names to CIDR prefixes."
}

variable "tags" {
  type        = map(string)
  description = "Resource tags."
}
