output "public_ip_ids" {

  value = {
    for key, ip in azurerm_public_ip.public_ip :
    key => ip.id
  }
}
output "public_ip_addresses" {

  value = {
    for key, ip in azurerm_public_ip.public_ip :
    key => ip.ip_address
  }
}