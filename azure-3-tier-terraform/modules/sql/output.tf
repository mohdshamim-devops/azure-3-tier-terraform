output "server_ids" {
  description = "Azure SQL logical server IDs keyed by sql_servers map key."
  value       = { for key, server in azurerm_mssql_server.this : key => server.id }
}

output "server_fqdns" {
  description = "Azure SQL logical server fully qualified domain names."
  value       = { for key, server in azurerm_mssql_server.this : key => server.fully_qualified_domain_name }
}

output "database_ids" {
  description = "Azure SQL database IDs keyed as server_key/database_key."
  value       = { for key, database in azurerm_mssql_database.this : key => database.id }
}
