resource_group = {
  resource1 = {
    rg_name  = "rg1"
    location = "eastus"
  }
}

vnets = {
  vnet1 = {
    vnet_name     = "vnet1"
    location      = "eastus"
    rg_name       = "rg1"
    address_space = ["10.0.0.0/16"]
  }
}

subnets = {
  subnet1 = {
    vnet_name        = "vnet1"
    location         = "eastus"
    rg_name          = "rg1"
    address_space    = ["10.0.0.0/16"]
    subnet_name      = "AppGatewaySubnet"
    address_prefixes = ["10.10.1.0/24"]
  }

  subnet2 = {
    vnet_name        = "vnet1"
    location         = "eastus"
    rg_name          = "rg1"
    address_space    = ["10.0.0.0/16"]
    subnet_name      = "FrontendSubnet"
    address_prefixes = ["10.10.2.0/24"]
  }

  subnet3 = {
    vnet_name        = "vnet1"
    location         = "eastus"
    rg_name          = "rg1"
    address_space    = ["10.0.0.0/16"]
    subnet_name      = "BackendSubnet"
    address_prefixes = ["10.10.3.0/24"]
  }

  subnet4 = {
    vnet_name        = "vnet1"
    location         = "eastus"
    rg_name          = "rg1"
    address_space    = ["10.0.0.0/16"]
    subnet_name      = "AzureBastionSubnet"
    address_prefixes = ["10.10.4.0/24"]
  }
  subnet5 = {
    vnet_name        = "vnet1"
    location         = "eastus"
    rg_name          = "rg1"
    address_space    = ["10.0.0.0/16"]
    subnet_name      = "PrivateEndpointSubnet"
    address_prefixes = ["10.10.5.0/24"]
  }
}
nsg = {
  frontend = {

    nsg_name = "nsg-frontend"
    location = "eastus"
    rg_name  = "rg1"

    security_rules = {

      allow_http = {
        name                       = "Allow-HTTP-From-AppGateway"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
      allow_https = {
        name                       = "Allow-HTTPS"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "443"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }

    }
  }
  backend = {

    nsg_name = "nsg-backend"
    location = "eastus"
    rg_name  = "rg1"

    security_rules = {

      allow_backend = {
        name                       = "Allow-Backend-From-Frontend"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "10.10.2.0/24"
        destination_address_prefix = "*"
      }

    }
  }
}

public_ips = {
  app_gateway = {
    name              = "pip-appgateway"
    location          = "eastus"
    rg_name           = "rg1"
    allocation_method = "Static"
    sku               = "Standard"
  }
  bastion = {
    name              = "pip-bastion"
    location          = "eastus"
    rg_name           = "rg1"
    allocation_method = "Static"
    sku               = "Standard"
  }
}
frontend_vms = {

  frontend1 = {

    nic_name = "nic-frontend1"
    location = "eastus"
    rg_name  = "rg1"
    vm_name  = "vm-frontend1"
    vm_size  = "Standard_B1s"

    ip_config_name        = "ipconfig-frontend1"
    private_ip_allocation = "Dynamic"

    admin_username       = "azureuser"
    os_disk_caching      = "ReadWrite"
    storage_account_type = "Standard_LRS"

    image_publisher = "Canonical"
    image_offer     = "UbuntuServer"
    image_sku       = "18.04-LTS"
    image_version   = "latest"
  }
}
backend_vms = {

  backend1 = {

    nic_name = "nic-backend1"
    location = "eastus"
    rg_name  = "rg1"
    vm_name  = "vm-backend1"
    vm_size  = "Standard_B1s"

    ip_config_name        = "ipconfig-backend1"
    private_ip_allocation = "Dynamic"

    admin_username = "azureuser"

    os_disk_caching      = "ReadWrite"
    storage_account_type = "Standard_LRS"

    image_publisher = "Canonical"
    image_offer     = "UbuntuServer"
    image_sku       = "18.04-LTS"
    image_version   = "latest"
  }
}
load_balancers = {
  lb1 = {
    name                           = "lb1"
    location                       = "eastus"
    rg_name                        = "rg1"
    sku                            = "Standard"
    frontend_ip_configuration_name = "frontend-ip-config"
    private_ip_address_allocation  = "Dynamic"
  }
}

application_gateways = {
  appgw = {
    name                = "appgw-3tier"
    location            = "eastus"
    resource_group_name = "rg1"
  }
}

bastion_hosts = {
  bastion = {
    name                = "bastion-3tier"
    location            = "eastus"
    resource_group_name = "rg1"
  }
}

frontend_admin_password = "P@ssw0rd1234"
backend_admin_password  = "sh@mim786786"
