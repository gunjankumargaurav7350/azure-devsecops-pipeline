output "resource_group_ids" {
  description = "Map of resource group IDs provisioned via for_each"
  value       = { for k, v in azurerm_resource_group.rg : k => v.id }
}

output "hub_vnet_id" {
  description = "Virtual Network resource ID for test compatibility"
  value       = module.virtual_networks[var.primary_vnet_key].vnet_id
}

output "subnet_ids" {
  description = "Map of provisioned subnet IDs for test compatibility"
  value       = module.virtual_networks[var.primary_vnet_key].subnet_ids
}

output "key_vault_uri" {
  description = "Azure Key Vault Vault URI"
  value       = module.key_vaults[var.primary_key_vault_key].vault_uri
}

output "virtual_networks" {
  description = "All virtual networks provisioned via modular for_each"
  value = {
    for k, v in module.virtual_networks : k => {
      id         = v.vnet_id
      name       = v.vnet_name
      subnet_ids = v.subnet_ids
    }
  }
}

output "key_vaults" {
  description = "All key vaults provisioned via modular for_each"
  value = {
    for k, v in module.key_vaults : k => {
      id        = v.id
      vault_uri = v.vault_uri
    }
  }
}
