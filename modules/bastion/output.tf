output "bastion_id" {
  value = {
    for key, host in azurerm_bastion_host.bastion : key => host.id
  }
}