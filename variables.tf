variable "resource_group_name" {
  description = "The name of the resource group"
  type        = string
  default     = "rg-projectA-dev-southafricanorth"
}

variable "location" {
  type    = string
  default = "South Africa North"
}

variable "virtual_network_name" {
  description = "The name of vNet"
  type        = string
  default     = "vnet-projectA-dev-southafricanorth"
}

variable "linux_vm_subnet_name" {
  description = "The name of the subnet for the Linux VM"
  type        = string
  default     = "vm-subnet"
}

variable "address_prefixes" {
  description = "The address prefixes for the subnets"
  type        = list(string)
  default     = ["10.0.0.0/24", "10.0.1.0/24"]
}
variable "address_space" {
  description = "The address space for the virtual network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}
variable "linux_vm_nic_name" {
  description = "The name of the network interface for the Linux VM"
  type        = string
  default     = "vm-linux-nic-dev-southafricanorth"
}

variable "vm_config" {
  type = object({
    name                   = string
    size                   = string
    admin_username         = string
    source_image_reference = map(string)
  })
  default = {
    name           = "vm-linux-dev-southafricanorth"
    size           = "Standard_B2ms"
    admin_username = "adminuser"
    source_image_reference = {
      publisher = "Canonical"
      offer     = "ubuntu-24_04-lts"
      sku       = "server"
      version   = "latest"
    }
  }
}