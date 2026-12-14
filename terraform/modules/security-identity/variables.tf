variable "environment" {
  type        = string
  description = "Target environment name."
}

variable "location" {
  type        = string
  description = "Azure region."
}

variable "resource_group_name" {
  type        = string
  description = "Target Resource Group name."
}

variable "key_vault_name" {
  type        = string
  description = "Globally unique Key Vault name (3-24 chars)."
}

variable "purge_protection_enabled" {
  type        = bool
  description = "Enable Key Vault purge protection."
  default     = true
}

variable "public_network_access_enabled" {
  type        = bool
  description = "Whether public network access is permitted on Key Vault."
  default     = false
}

variable "tags" {
  type        = map(string)
  description = "Resource tags."
}
