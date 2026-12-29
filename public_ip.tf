resource "azurerm_public_ip" "bastion_ip" {
  name                = "ebastionip-projectA-dev-southafricanorth"
  location            = module.resource_group.resource_group_location
  resource_group_name = module.resource_group.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
}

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