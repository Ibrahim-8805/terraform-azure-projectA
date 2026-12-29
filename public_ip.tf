resource "azurerm_public_ip" "bastion_ip" {
  name                = "ebastionip-projectA-dev-southafricanorth"
  location            = module.resource_group.resource_group_location
  resource_group_name = module.resource_group.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
}

https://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@github.com/Ibrahim-8805/terraform-azure-projectA
.git