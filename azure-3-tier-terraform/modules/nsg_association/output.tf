output "association_ids" {
  description = "Map of Subnet NSG association IDs."
  value       = { for key, assoc in azurerm_subnet_network_security_group_association.association : key => assoc.id }
}
