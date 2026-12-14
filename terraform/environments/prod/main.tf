terraform {
  required_version = ">= 1.6.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-lz-tfstate-core"
    storage_account_name = "stlzremotestate001"
    container_name       = "tfstate"
    key                  = "prod.landingzone.tfstate"
    use_oidc             = true
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "lz" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

module "network" {
  source              = "../../modules/network-hub-spoke"
  environment         = var.environment
  location            = var.location
  resource_group_name = azurerm_resource_group.lz.name
  create_hub          = var.create_hub
  hub_address_space   = var.hub_address_space
  spoke_address_space = var.spoke_address_space
  spoke_subnets       = var.spoke_subnets
  tags                = var.tags
}

module "security" {
  source                        = "../../modules/security-identity"
  environment                   = var.environment
  location                      = var.location
  resource_group_name           = azurerm_resource_group.lz.name
  key_vault_name                = var.key_vault_name
  purge_protection_enabled      = true
  public_network_access_enabled = false
  tags                          = var.tags
}

module "governance" {
  source            = "../../modules/governance-policy"
  environment       = var.environment
  resource_group_id = azurerm_resource_group.lz.id
  rbac_assignments = {
    workload_reader = {
      principal_id         = module.security.managed_identity_principal_id
      role_definition_name = "Reader"
    }
  }
}
