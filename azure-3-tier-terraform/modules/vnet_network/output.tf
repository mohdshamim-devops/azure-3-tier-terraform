output "vnet_ids" {
  description = "Virtual Network IDs keyed by vnets map key."
  value = {
    for key, vnet in azurerm_virtual_network.vnet :
    key => vnet.id
  }
}
