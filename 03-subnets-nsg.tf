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

resource "azurerm_network_security_group" "nsg" {
  name                = "linuxvmnsg-projectA-dev-southafricanorth"
  location            = module.resource_group.resource_group_location
  resource_group_name = module.resource_group.resource_group_name

  dynamic "security_rule" {
    for_each = var.nsg_rules
    iterator = rule

    content {
      name                       = rule.key
      priority                   = rule.value.priority
      direction                  = rule.value.direction
      access                     = rule.value.access
      protocol                   = rule.value.protocol
      source_port_range          = rule.value.source_port_range
      destination_port_range     = rule.value.destination_port_range
      source_address_prefix      = rule.value.source_address_prefix
      destination_address_prefix = rule.value.destination_address_prefix
    }
  }

}

