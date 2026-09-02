resource "azurerm_bastion_host" "bastion" {
  for_each = var.bastion_hosts

  name                = each.value.name
  location            = each.value.location
  resource_group_name = try(each.value.resource_group_name, each.value.rg_name)
  sku                 = try(each.value.sku, "Basic")

  ip_configuration {
    name                 = "bastion-ip-config"
    subnet_id            = each.value.subnet_id
    public_ip_address_id = each.value.public_ip_id
  }
}