resource "azurerm_network_interface" "vm-linux-nic-dev-southafricanorth" {
  name                = var.linux_vm_nic_name
  location            = azurerm_resource_group.rg-projectA-dev-southafricanorth.location
  resource_group_name = azurerm_resource_group.rg-projectA-dev-southafricanorth.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.vm-subnet.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_linux_virtual_machine" "vm-linux-dev-southafricanorth" {
  name                = var.linux_vm_name
  resource_group_name = azurerm_resource_group.rg-projectA-dev-southafricanorth.name
  location            = azurerm_resource_group.rg-projectA-dev-southafricanorth.location
  size                = "Standard_B2ms"
  admin_username      = "adminuser"
  network_interface_ids = [
    azurerm_network_interface.vm-linux-nic-dev-southafricanorth.id,
  ]

  admin_ssh_key {
    username   = "adminuser"
    public_key = file("~/.ssh/azure_vm_key.pub")
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = var.source_image_reference["publisher"]
    offer     = var.source_image_reference["offer"]
    sku       = var.source_image_reference["sku"]
    version   = var.source_image_reference["version"]
  }
}