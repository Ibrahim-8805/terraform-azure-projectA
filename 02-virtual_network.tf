resource "azurerm_virtual_network" "vnet-projectA-dev-southafricanorth" {
  name                = var.virtual_network_name
  location            = module.resource_group.resource_group_location
  resource_group_name = module.resource_group.resource_group_name
  address_space       = var.address_space

  subnet {
    name             = "vm-subnet"
    address_prefixes = var.address_prefixes
  }
}