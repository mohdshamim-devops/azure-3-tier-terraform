data "azurerm_client_config" "current" {}

locals {
  secrets = {
    for secret in flatten([
      for vault_key, vault in var.key_vaults : [
        for secret_key, secret in try(vault.secrets, {}) :
        merge(secret, { vault_key = vault_key, secret_key = secret_key })
      ]
    ]) : "${secret.vault_key}/${secret.secret_key}" => secret
  }
}

resource "azurerm_key_vault" "this" {
  for_each = var.key_vaults

  name                          = each.value.name
  location                      = each.value.location
  resource_group_name           = each.value.resource_group_name
  tenant_id                     = try(each.value.tenant_id, data.azurerm_client_config.current.tenant_id)
  sku_name                      = try(each.value.sku_name, "standard")
  soft_delete_retention_days    = try(each.value.soft_delete_retention_days, 7)
  purge_protection_enabled      = try(each.value.purge_protection_enabled, true)
  public_network_access_enabled = try(each.value.public_network_access_enabled, false)
  rbac_authorization_enabled    = try(each.value.rbac_authorization_enabled, true)
  tags                          = try(each.value.tags, null)
}

resource "azurerm_key_vault_secret" "this" {
  for_each = local.secrets

  name         = each.value.name
  value        = each.value.value
  key_vault_id = azurerm_key_vault.this[each.value.vault_key].id
  content_type = try(each.value.content_type, null)
  tags         = try(each.value.tags, null)
}
