resource "azurerm_public_ip" "bastion_ip" {
  name                = "ebastionip-projectA-dev-southafricanorth"
  location            = azurerm_resource_group.rg-projectA-dev-southafricanorth.location
  resource_group_name = azurerm_resource_group.rg-projectA-dev-southafricanorth.name
  allocation_method   = "Static"
  sku                 = "Standard"
}

