variable "environment" {
  type        = string
  description = "Target environment name."
}

variable "resource_group_id" {
  type        = string
  description = "Target Resource Group ID for policy and RBAC scope."
}

variable "mandatory_tags" {
  type        = list(string)
  description = "List of mandatory tag keys enforced via Azure Policy."
  default     = ["Environment", "Owner", "CostCenter", "ManagedBy"]
}

variable "rbac_assignments" {
  type = map(object({
    principal_id         = string
    role_definition_name = string
  }))
  description = "Map of RBAC role assignments applied to the Resource Group."
  default     = {}
}
