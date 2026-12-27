resource "azurerm_bastion_host" "bastion" {
  name                = "bastionip-projectA-dev-southafricanorth"
  location            = azurerm_resource_group.rg-projectA-dev-southafricanorth.location
  resource_group_name = azurerm_resource_group.rg-projectA-dev-southafricanorth.name
 

  ip_configuration {
    name                 = "BastionIpConfiguration"
    subnet_id            = azurerm_subnet.bastion.id
    public_ip_address_id = azurerm_public_ip.bastion_ip.id
  }
}