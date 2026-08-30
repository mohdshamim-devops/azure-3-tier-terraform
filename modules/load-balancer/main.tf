resource "azurerm_lb" "lb" {
  for_each = var.load_balancers

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  sku                 = each.value.sku

  frontend_ip_configuration {
    name                          = each.value.frontend_ip_configuration_name
    private_ip_address_allocation = each.value.private_ip_address_allocation
  }
}

resource "azurerm_lb_backend_address_pool" "pool" {
  for_each = azurerm_lb.lb

  name            = "backend-pool"
  loadbalancer_id = each.value.id
}

resource "azurerm_network_interface_backend_address_pool_association" "backend" {
  for_each = merge([
    for lb_key, lb in var.load_balancers : {
      for nic_key, nic in lb.backend_nics : "${lb_key}-${nic_key}" => merge(nic, { lb_key = lb_key })
    }
  ]...)

  network_interface_id    = each.value.nic_id
  ip_configuration_name   = each.value.ip_config_name
  backend_address_pool_id = azurerm_lb_backend_address_pool.pool[each.value.lb_key].id
}

resource "azurerm_lb_probe" "http" {
  for_each = azurerm_lb.lb

  name            = "backend-http-probe"
  loadbalancer_id = each.value.id
  protocol        = "Http"
  port            = 80
  request_path    = "/"
}

resource "azurerm_lb_rule" "http" {
  for_each = azurerm_lb.lb

  name                           = "backend-http"
  loadbalancer_id                = each.value.id
  protocol                       = "Tcp"
  frontend_port                  = 80
  backend_port                   = 80
  frontend_ip_configuration_name = var.load_balancers[each.key].frontend_ip_configuration_name
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.pool[each.key].id]
  probe_id                       = azurerm_lb_probe.http[each.key].id
}