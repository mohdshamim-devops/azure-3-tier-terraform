variable "resource_group" {}
variable "vnets" {}
variable "subnets" {}
variable "nsg" {}
variable "public_ips" {}
variable "frontend_vms" {}
variable "backend_vms" {}
variable "load_balancers" {}
variable "bastion_hosts" {}
variable "application_gateways" {}
variable "sql_servers" {
  description = "Azure SQL logical servers and their databases. Supply administrator passwords through a secure tfvars file or TF_VAR_sql_servers."
  default     = {}
}
variable "key_vaults" {
  description = "Azure Key Vaults and their optional secrets. Supply secret values through a secure tfvars file or TF_VAR_key_vaults."
  default     = {}
}

variable "sql_private_endpoints" {
  description = "Map of SQL private endpoints. Each item requires name, location, resource_group_name, sql_server_key, subnet_key, and vnet_key."
  type        = any
  default     = {}
}

