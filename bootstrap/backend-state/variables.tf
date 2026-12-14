variable "resource_group_name" {
  type        = string
  description = "Resource Group for remote Terraform state storage."
  default     = "rg-lz-tfstate-core"
}

variable "location" {
  type        = string
  description = "Azure region for remote state storage."
  default     = "centralindia"
}

variable "storage_account_name" {
  type        = string
  description = "Globally unique Storage Account name for Terraform remote state."
  default     = "stlzremotestate001"
}

variable "container_name" {
  type        = string
  description = "Private blob container for environment state files."
  default     = "tfstate"
}

variable "tags" {
  type        = map(string)
  description = "Mandatory governance tags."
  default = {
    Environment = "shared"
    Owner       = "platform-engineering"
    CostCenter  = "CC-PLATFORM-001"
    ManagedBy   = "Terraform"
  }
}
