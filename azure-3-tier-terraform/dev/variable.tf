variable "resource_group" {
  description = "Map of resource group configurations keyed by logical name."
  type = map(object({
    rg_name  = string
    location = string
  }))
  default = {}
}

variable "vnets" {
  description = "Map of virtual network configurations keyed by logical name."
  type = map(object({
    vnet_name     = string
    location      = string
    rg_name       = string
    address_space = list(string)
  }))
  default = {}
}

variable "subnets" {
  description = "Map of subnet configurations keyed by logical name."
  type = map(object({
    vnet_name        = string
    location         = string
    rg_name          = string
    address_space    = list(string)
    subnet_name      = string
    address_prefixes = list(string)
  }))
  default = {}
}

variable "nsg" {
  description = "Map of NSG configurations keyed by logical name."
  type = map(object({
    nsg_name = string
    location = string
    rg_name  = string
    security_rules = map(object({
      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = string
      destination_port_range     = string
      source_address_prefix      = string
      destination_address_prefix = string
    }))
  }))
  default = {}
}

variable "public_ips" {
  description = "Map of public IP configurations keyed by logical name."
  type = map(object({
    name              = string
    location          = string
    rg_name           = string
    allocation_method = string
    sku               = string
  }))
  default = {}
}

variable "frontend_vms" {
  description = "Map of frontend VM configurations keyed by logical name."
  type        = map(any)
  default     = {}
}

variable "backend_vms" {
  description = "Map of backend VM configurations keyed by logical name."
  type        = map(any)
  default     = {}
}

variable "load_balancers" {
  description = "Map of load balancer configurations keyed by logical name."
  type        = map(any)
  default     = {}
}

variable "bastion_hosts" {
  description = "Map of Bastion host configurations keyed by logical name."
  type        = map(any)
  default     = {}
}

variable "application_gateways" {
  description = "Map of application gateway configurations keyed by logical name."
  type        = map(any)
  default     = {}
}

variable "frontend_admin_password" {
  description = "Administrator password for frontend virtual machines"
  type        = string
  sensitive   = true
  default     = null
}

variable "backend_admin_password" {
  description = "Administrator password for backend virtual machines"
  type        = string
  sensitive   = true
  default     = null
}

variable "sql_servers" {
  description = "Azure SQL logical servers and their databases. Supply administrator passwords through a secure tfvars file or TF_VAR_sql_servers."
  type        = map(any)
  default     = {}
}

variable "key_vaults" {
  description = "Azure Key Vaults and their optional secrets. Supply secret values through a secure tfvars file or TF_VAR_key_vaults."
  type        = map(any)
  default     = {}
}

variable "sql_private_endpoints" {
  description = "Map of SQL private endpoints. Each item requires name, location, resource_group_name, sql_server_key, subnet_key, and vnet_key."
  type        = map(any)
  default     = {}
}
