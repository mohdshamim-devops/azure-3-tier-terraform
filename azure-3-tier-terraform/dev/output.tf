output "resource_group_names" {
  description = "Names of provisioned resource groups."
  value       = module.resource_group.resource_group_names
}

output "vnet_ids" {
  description = "IDs of provisioned Virtual Networks."
  value       = module.vnet_network.vnet_ids
}

output "subnet_ids" {
  description = "IDs of provisioned Subnets."
  value       = module.subnet_network.subnet_ids
}

output "public_ip_addresses" {
  description = "Allocated Public IP addresses."
  value       = module.public_ip.public_ip_addresses
}

output "frontend_vm_private_ips" {
  description = "Private IP addresses of frontend virtual machines."
  value       = module.frontend_vm.private_ip_addresses
}

output "backend_vm_private_ips" {
  description = "Private IP addresses of backend virtual machines."
  value       = module.backend_vm.private_ip_addresses
}

output "application_gateway_ids" {
  description = "IDs of provisioned Application Gateways."
  value       = module.application_gateway.application_gateway_id
}

output "load_balancer_ids" {
  description = "IDs of provisioned Load Balancers."
  value       = module.load_balancer.lb_ids
}

output "bastion_ids" {
  description = "IDs of provisioned Bastion Hosts."
  value       = module.bastion.bastion_id
}

output "key_vault_uris" {
  description = "Key Vault URIs."
  value       = module.key_vault.key_vault_uris
}

output "sql_server_ids" {
  description = "SQL Server IDs."
  value       = module.sql.server_ids
}
