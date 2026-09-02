resource "azurerm_network_interface" "nic" {
  for_each = var.frontend_vms

  name                = each.value.nic_name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  ip_configuration {
    name                          = each.value.ip_config_name
    subnet_id                     = each.value.subnet_id
    private_ip_address_allocation = each.value.private_ip_allocation
  }
}

resource "azurerm_linux_virtual_machine" "vm" {
  for_each = var.frontend_vms

  name                = each.value.vm_name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  size                            = each.value.vm_size
  admin_username                  = each.value.admin_username
  admin_password                  = coalesce(try(each.value.admin_password, null), var.admin_password)
  disable_password_authentication = false

  network_interface_ids = [
    azurerm_network_interface.nic[each.key].id
  ]

  os_disk {
    caching              = each.value.os_disk_caching
    storage_account_type = each.value.storage_account_type
  }

  source_image_reference {
    publisher = each.value.image_publisher
    offer     = each.value.image_offer
    sku       = each.value.image_sku
    version   = each.value.image_version
  }
}