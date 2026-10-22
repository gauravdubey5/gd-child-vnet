output "id" {
  description = "The virtual NetworkConfiguration ID."
  value       = azurerm_virtual_network.vnet.id
}

output "name" {
  description = "The name of the virtual network."
  value       = azurerm_virtual_network.vnet.name
}

output "resource_group_name" {
  description = "The name of the resource group in which the virtual network was created."
  value       = azurerm_virtual_network.vnet.resource_group_name
}

output "location" {
  description = "The location of the virtual network."
  value       = azurerm_virtual_network.vnet.location
}

output "address_space" {
  description = "The list of address spaces of the virtual network."
  value       = azurerm_virtual_network.vnet.address_space
}

output "guid" {
  description = "The GUID of the virtual network."
  value       = azurerm_virtual_network.vnet.guid
}
