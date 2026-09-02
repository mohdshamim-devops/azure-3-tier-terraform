output "key_vault_ids" {
  description = "Key Vault IDs keyed by key_vaults map key."
  value       = { for key, vault in azurerm_key_vault.this : key => vault.id }
}

output "key_vault_uris" {
  description = "Key Vault URIs keyed by key_vaults map key."
  value       = { for key, vault in azurerm_key_vault.this : key => vault.vault_uri }
}
