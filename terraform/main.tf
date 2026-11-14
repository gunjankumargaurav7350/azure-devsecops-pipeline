# ------------------------------------------------------------------------------
# Resource Groups Provisioned with for_each
# ------------------------------------------------------------------------------
resource "azurerm_resource_group" "rg" {
  for_each = var.resource_groups

  name     = "rg-${var.environment}-${each.key}"
  location = each.value.location
  tags     = each.value.tags
}

# ------------------------------------------------------------------------------
# Modular Virtual Networks using for_each
# ------------------------------------------------------------------------------
module "virtual_networks" {
  source   = "./modules/virtual_network"
  for_each = var.virtual_networks

  vnet_name           = "vnet-${var.environment}-${each.key}"
  location            = var.location
  resource_group_name = azurerm_resource_group.rg[each.value.resource_group_key].name
  address_space       = each.value.address_space
  subnets             = each.value.subnets
  tags                = merge({ Environment = var.environment, ManagedBy = "DevSecOps-Pipeline" }, each.value.tags)
}

# ------------------------------------------------------------------------------
# Modular Azure Key Vault (Enforcing CIS Controls & Zero Trust) using for_each
# ------------------------------------------------------------------------------
data "azurerm_client_config" "current" {}

module "key_vaults" {
  source   = "./modules/key_vault"
  for_each = var.key_vaults

  name                       = "kv-${var.environment}-${each.key}"
  location                   = var.location
  resource_group_name        = azurerm_resource_group.rg[each.value.resource_group_key].name
  tenant_id                  = data.azurerm_client_config.current.tenant_id
  sku_name                   = each.value.sku_name
  soft_delete_retention_days = each.value.soft_delete_retention_days
  purge_protection_enabled   = each.value.purge_protection_enabled
  tags                       = merge({ Environment = var.environment, Compliance = "CIS-Azure-Security" }, each.value.tags)
}
