resource "azurerm_application_gateway" "appgw" {
  for_each = var.application_gateways

  name                = each.value.name
  location            = each.value.location
  resource_group_name = try(each.value.resource_group_name, each.value.rg_name)

  sku {
    name = try(each.value.sku_name, "WAF_v2")
    tier = try(each.value.sku_tier, "WAF_v2")
  }

  autoscale_configuration {
    min_capacity = try(each.value.min_capacity, 0)
    max_capacity = try(each.value.max_capacity, 2)
  }

  gateway_ip_configuration {
    name      = "appgw-ip-config"
    subnet_id = each.value.subnet_id
  }

  frontend_ip_configuration {
    name                 = "appgw-public-frontend"
    public_ip_address_id = each.value.public_ip_id
  }

  frontend_port {
    name = "http-port"
    port = 80
  }

  http_listener {
    name                           = "http-listener"
    frontend_ip_configuration_name = "appgw-public-frontend"
    frontend_port_name             = "http-port"
    protocol                       = "Http"
  }

  backend_address_pool {
    name         = "frontend-backend-pool"
    ip_addresses = each.value.frontend_private_ips
  }

  backend_http_settings {
    name                  = "frontend-http-settings"
    cookie_based_affinity = "Disabled"
    port                  = 80
    protocol              = "Http"
    request_timeout       = 30
  }

  request_routing_rule {
    name                       = "frontend-routing-rule"
    rule_type                  = "Basic"
    http_listener_name         = "http-listener"
    backend_address_pool_name  = "frontend-backend-pool"
    backend_http_settings_name = "frontend-http-settings"
    priority                   = 100
  }

  waf_configuration {
    enabled          = true
    firewall_mode    = "Prevention"
    rule_set_type    = "OWASP"
    rule_set_version = "3.2"
  }
}
