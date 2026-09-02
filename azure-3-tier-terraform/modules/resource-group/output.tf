output "resource_group_names" {
  description = "Map of resource group names."
  value       = { for key, rg in azurerm_resource_group.rg : key => rg.name }
}

output "resource_group_ids" {
  description = "Map of resource group IDs."
  value       = { for key, rg in azurerm_resource_group.rg : key => rg.id }
}

output "resource_group_locations" {
  description = "Map of resource group locations."
  value       = { for key, rg in azurerm_resource_group.rg : key => rg.location }
}
