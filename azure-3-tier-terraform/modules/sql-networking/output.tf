output "private_endpoint_ids" {
  description = "Private endpoint IDs keyed by private_endpoints map key."
  value       = { for key, ep in azurerm_private_endpoint.sql : key => ep.id }
}

output "private_dns_zone_ids" {
  description = "Private DNS Zone IDs keyed by resource_group_name."
  value       = { for key, zone in azurerm_private_dns_zone.sql : key => zone.id }
}
