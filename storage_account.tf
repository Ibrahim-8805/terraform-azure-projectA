resource "azurerm_storage_account" "storage_account_name" {
for_each = var.storage_account_name
  name                     = each.key
  resource_group_name      = azurerm_resource_group.rg-projectA-dev-southafricanorth.name
  location                 = azurerm_resource_group.rg-projectA-dev-southafricanorth.location
  account_tier             = each.value.tier
  account_replication_type = each.value.replication_type

  tags = local.common_tags
}

resource "azurerm_storage_container" "storage_container" {
  name                  = "syslog"
  storage_account_id  = azurerm_storage_account.storage_account_name["stprojectadevsan1"].id

}