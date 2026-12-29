resource "azurerm_subnet" "vm-subnet" {
  name                 = var.linux_vm_subnet_name
  resource_group_name  = module.resource_group.resource_group_name
  virtual_network_name = azurerm_virtual_network.vnet-projectA-dev-southafricanorth.name
  address_prefixes     = [var.address_prefixes[0]]
}

resource "azurerm_subnet" "bastion" {
  name                 = "AzureBastionSubnet"
  resource_group_name  = module.resource_group.resource_group_name
  virtual_network_name = azurerm_virtual_network.vnet-projectA-dev-southafricanorth.name
  address_prefixes     = [var.address_prefixes[1]]
}

