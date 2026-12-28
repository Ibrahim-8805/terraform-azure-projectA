resource "azurerm_resource_group" "rg-projectA-dev-southafricanorth" {
  name     = var.resource_group_name
  location = var.location

  tags = local.common_tags

}


  