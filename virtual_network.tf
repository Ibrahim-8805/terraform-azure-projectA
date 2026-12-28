resource "azurerm_virtual_network" "vnet-projectA-dev-southafricanorth" {
  name                = var.virtual_network_name
  location            = azurerm_resource_group.rg-projectA-dev-southafricanorth.location
  resource_group_name = azurerm_resource_group.rg-projectA-dev-southafricanorth.name
  address_space       = var.address_space

  subnet {
    name             = "vm-subnet"
    address_prefixes = var.address_prefixes
  }
}