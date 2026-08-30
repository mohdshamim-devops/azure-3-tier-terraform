locals {
  databases = {
    for database in flatten([
      for server_key, server in var.sql_servers : [
        for database_key, database in try(server.databases, {}) :
        merge(database, { server_key = server_key, database_key = database_key })
      ]
    ]) : "${database.server_key}/${database.database_key}" => database
  }

  firewall_rules = {
    for rule in flatten([
      for server_key, server in var.sql_servers : [
        for rule_key, rule in try(server.firewall_rules, {}) :
        merge(rule, { server_key = server_key, rule_key = rule_key })
      ]
    ]) : "${rule.server_key}/${rule.rule_key}" => rule
  }
}

resource "azurerm_mssql_server" "this" {
  for_each = var.sql_servers

  name                          = each.value.name
  resource_group_name           = each.value.resource_group_name
  location                      = each.value.location
  version                       = try(each.value.version, "12.0")
  administrator_login           = each.value.administrator_login
  administrator_login_password  = each.value.administrator_login_password
  minimum_tls_version           = try(each.value.minimum_tls_version, "1.2")
  public_network_access_enabled = try(each.value.public_network_access_enabled, false)
  tags                          = try(each.value.tags, null)
}

resource "azurerm_mssql_database" "this" {
  for_each = local.databases

  name      = each.value.name
  server_id = azurerm_mssql_server.this[each.value.server_key].id
  sku_name  = try(each.value.sku_name, "Basic")
  tags      = try(each.value.tags, null)
}

resource "azurerm_mssql_firewall_rule" "this" {
  for_each = local.firewall_rules

  name             = each.value.name
  server_id        = azurerm_mssql_server.this[each.value.server_key].id
  start_ip_address = each.value.start_ip_address
  end_ip_address   = each.value.end_ip_address
}
