output "vm_ids" {

  value = {
    for key, vm in azurerm_linux_virtual_machine.vm :
    key => vm.id
  }
}
output "private_ip_addresses" {

  value = {
    for key, nic in azurerm_network_interface.nic :
    key => nic.private_ip_address
  }
}
output "nic_ids" {

  value = {
    for key, nic in azurerm_network_interface.nic :
    key => nic.id
  }
}