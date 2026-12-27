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
  type    = string
  default = "vm-subnet"
}

variable "address_prefixes" {
  type    = list(string)
  default = ["10.0.0.0/24", "10.0.1.0/24"]
}
variable "address_space" {
  type    = list(string)
  default = ["10.0.0.0/16"]
}
variable "linux_vm_nic_name" {
  type    = string
  default = "vm-linux-nic-dev-southafricanorth"
  }

variable "linux_vm_name" {
    type    = string
    default = "vm-linux-dev-southafricanorth"
}

variable "source_image_reference" {
  type = map(string)
  default = {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }
}