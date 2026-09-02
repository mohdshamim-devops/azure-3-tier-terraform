resource "azurerm_public_ip" "public_ip" {

  for_each = var.public_ips

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  allocation_method = each.value.allocation_method
  sku               = each.value.sku
}