resource "azurerm_storage_account" "storage_account" {
  name                     = "stprojectadevsan"
  resource_group_name      = azurerm_resource_group.rg-projectA-dev-southafricanorth.name
  location                 = azurerm_resource_group.rg-projectA-dev-southafricanorth.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  }