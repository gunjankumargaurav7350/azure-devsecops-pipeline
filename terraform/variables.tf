variable "environment" {
  type        = string
  description = "Target environment (dev, staging, prod)"
  default     = "prod"
}

variable "location" {
  type        = string
  description = "Azure region for deployment"
  default     = "eastus"
}

variable "primary_vnet_key" {
  type        = string
  description = "Key of the primary VNet for test compatibility"
  default     = "hub"
}

variable "primary_key_vault_key" {
  type        = string
  description = "Key of the primary Key Vault"
  default     = "sec01"
}

variable "resource_groups" {
  type = map(object({
    location = string
    tags     = map(string)
  }))
  description = "Resource groups to create using for_each"
  default = {
    "network" = {
      location = "eastus"
      tags = {
        Workload   = "Hub-Network"
        ManagedBy  = "Terraform"
        Compliance = "CIS-Azure"
      }
    },
    "security" = {
      location = "eastus"
      tags = {
        Workload   = "KeyVault-Security"
        ManagedBy  = "Terraform"
        Compliance = "CIS-Azure"
      }
    }
  }
}

variable "virtual_networks" {
  type = map(object({
    resource_group_key = string
    address_space      = list(string)
    tags               = optional(map(string), {})
    subnets = map(object({
      cidr_block           = string
      service_endpoints    = optional(list(string), [])
      enforce_private_link = optional(bool, false)
    }))
  }))
  description = "Virtual networks provisioned via modular for_each"
  default = {
    "hub" = {
      resource_group_key = "network"
      address_space      = ["10.0.0.0/16"]
      subnets = {
        "snet-gateway" = {
          cidr_block           = "10.0.1.0/24"
          service_endpoints    = []
          enforce_private_link = false
        },
        "snet-workload" = {
          cidr_block           = "10.0.2.0/24"
          service_endpoints    = ["Microsoft.KeyVault", "Microsoft.Storage"]
          enforce_private_link = true
        }
      }
    }
  }
}

variable "key_vaults" {
  type = map(object({
    resource_group_key         = string
    sku_name                   = optional(string, "premium")
    soft_delete_retention_days = optional(number, 90)
    purge_protection_enabled   = optional(bool, true)
    tags                       = optional(map(string), {})
  }))
  description = "Key vaults provisioned via modular for_each"
  default = {
    "sec01" = {
      resource_group_key         = "security"
      sku_name                   = "premium"
      soft_delete_retention_days = 90
      purge_protection_enabled   = true
    }
  }
}
