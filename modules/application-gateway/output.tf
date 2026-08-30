output "application_gateway_id" {
  value = {
    for key, gateway in azurerm_application_gateway.appgw : key => gateway.id
  }
}

output "frontend_public_ip" {
  value = {
    for key, gateway in var.application_gateways : key => gateway.public_ip_id
  }
}