locals {
  private_dns_zones = {
    for endpoint in values(var.private_endpoint_name) : endpoint.rg_name => endpoint
  }

  virtual_network_links = {
    for endpoint in values(var.private_endpoint_name) : "${endpoint.rg_name}/${endpoint.vnet_id}" => endpoint
  }
}

resource "azurerm_private_dns_zone" "sql" {
  for_each = local.private_dns_zones

  name                = "privatelink.database.windows.net"
  resource_group_name = each.value.rg_name
}

resource "azurerm_private_dns_zone_virtual_network_link" "sql" {
  for_each = local.virtual_network_links

  name                = "sql-dns-vnet-link-${substr(md5(each.key), 0, 8)}"
  private_dns_zone_id = azurerm_private_dns_zone.sql[each.value.rg_name].id
  virtual_network_id  = each.value.vnet_id
}

resource "azurerm_private_endpoint" "sql" {
  for_each = var.private_endpoint_name

  name                = each.value.endpoint_name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  subnet_id           = each.value.subnet_id

  private_service_connection {
    name                           = "${each.value.endpoint_name}-connection"
    private_connection_resource_id = each.value.sql_server_id
    is_manual_connection           = false
    subresource_names              = ["sqlServer"]
  }

  private_dns_zone_group {
    name                 = "sql-dns-zone-group"
    private_dns_zone_ids = [azurerm_private_dns_zone.sql[each.value.rg_name].id]
  }

  depends_on = [azurerm_private_dns_zone_virtual_network_link.sql]
}
