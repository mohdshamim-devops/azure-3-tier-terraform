module "resource_group" {
  source         = "../modules/resource-group"
  resource_group = var.resource_group
}

module "vnet_network" {
  depends_on = [module.resource_group]
  source     = "../modules/vnet_network"
  vnets      = var.vnets
}

module "subnet_network" {
  depends_on = [module.resource_group, module.vnet_network]
  source     = "../modules/subnet"
  subnets    = var.subnets
}

module "nsg_network" {
  depends_on = [module.resource_group, module.vnet_network, module.subnet_network]
  source     = "../modules/nsg"
  nsg        = var.nsg
}

module "nsg_association" {
  depends_on = [module.resource_group, module.vnet_network, module.subnet_network, module.nsg_network]
  source     = "../modules/nsg_association"

  nsg_association = {
    frontend = {
      subnet_id                 = module.subnet_network.subnet_ids["subnet2"]
      network_security_group_id = module.nsg_network.nsg_ids["frontend"]
    }

    backend = {
      subnet_id                 = module.subnet_network.subnet_ids["subnet3"]
      network_security_group_id = module.nsg_network.nsg_ids["backend"]
    }
  }
}

module "public_ip" {
  source     = "../modules/public_ip"
  public_ips = var.public_ips
}

module "frontend_vm" {
  source         = "../modules/frontend_vm"
  admin_password = var.frontend_admin_password
  frontend_vms = {
    for key, vm in var.frontend_vms : key => merge(
      vm,
      {
        subnet_id = module.subnet_network.subnet_ids["subnet2"]
      }
    )
  }
}

module "backend_vm" {
  source         = "../modules/backend_vm"
  admin_password = var.backend_admin_password
  backend_vms = {
    for key, vm in var.backend_vms : key => merge(
      vm,
      {
        subnet_id = module.subnet_network.subnet_ids["subnet3"]
      }
    )
  }
}

module "load_balancer" {
  source = "../modules/load-balancer"

  load_balancers = {
    for key, lb in var.load_balancers : key => merge(lb, {
      subnet_id = module.subnet_network.subnet_ids["subnet3"]
    })
  }

  backend_nics = {
    for vm_key, vm in var.backend_vms : vm_key => {
      lb_key         = "lb1"
      nic_id         = module.backend_vm.nic_ids[vm_key]
      ip_config_name = vm.ip_config_name
    }
  }
}

module "application_gateway" {
  source = "../modules/application-gateway"

  application_gateways = {
    for key, gateway in var.application_gateways : key => merge(gateway, {
      subnet_id            = module.subnet_network.subnet_ids["subnet1"]
      public_ip_id         = module.public_ip.public_ip_ids["app_gateway"]
      frontend_private_ips = values(module.frontend_vm.private_ip_addresses)
    })
  }
}

module "bastion" {
  source = "../modules/bastion"

  bastion_hosts = {
    for key, host in var.bastion_hosts : key => merge(host, {
      subnet_id    = module.subnet_network.subnet_ids["subnet4"]
      public_ip_id = module.public_ip.public_ip_ids["bastion"]
    })
  }
}

module "sql" {
  depends_on  = [module.resource_group]
  source      = "../modules/sql"
  sql_servers = var.sql_servers
}

module "key_vault" {
  depends_on = [module.resource_group]
  source     = "../modules/key-vault"
  key_vaults = var.key_vaults
}

module "sql_networking" {
  depends_on = [module.resource_group, module.vnet_network, module.subnet_network, module.sql]
  source     = "../modules/sql-networking"

  private_endpoints = {
    for key, endpoint in var.sql_private_endpoints : key => merge(endpoint, {
      subnet_id     = module.subnet_network.subnet_ids[endpoint.subnet_key]
      sql_server_id = module.sql.server_ids[endpoint.sql_server_key]
      vnet_id       = module.vnet_network.vnet_ids[endpoint.vnet_key]
    })
  }
}

