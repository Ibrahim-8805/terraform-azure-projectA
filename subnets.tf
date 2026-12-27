resource "azurerm_subnet" "vm-subnet" {
  name                 = var.linux_vm_subnet_name
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.vnet-projectA-dev-southafricanorth.name
  address_prefixes     = [var.address_prefixes[0]]
}