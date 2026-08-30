output "private_endpoint_id" {

  value = { for key, endpoint in azurerm_private_endpoint.sql : key => endpoint.id }
}

output "private_ip_address" {

  value = { for key, endpoint in azurerm_private_endpoint.sql : key => endpoint.private_service_connection[0].private_ip_address }
}
