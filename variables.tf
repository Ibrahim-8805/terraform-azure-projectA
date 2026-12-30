variable "resource_group_name" {
  description = "The name of the resource group"
  type        = string
  default     = "rg-projectA-dev-southafricanorth"
}

variable "location" {
  type    = string
  default = "South Africa North"
}

variable "project_name" {
  description = "The name of the project"
  type        = string
  default     = "projectA"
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
variable "data_collection_rule_name" {
  description = "The name of the data collection rule"
  type        = string
  default     = "dcr-projectA-dev-southafricanorth"
}

variable "storage_account_name" {
  description = "The name of the storage account"
  type = map(object({
    tier             = string
    replication_type = string
  }))
  default = {
    "stprojectadevsan1" = {
      tier             = "Standard"
      replication_type = "LRS"
    },
    "stprojectadevsan2" = {
      tier             = "Premium"
      replication_type = "LRS"
    }
  }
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

variable "bastion_name" {
  description = "The name of the network interface for the Bastion host"
  type        = string
  default     = "bastion-nic-dev-southafricanorth"
}

variable "bastion_ip_name" {
  description = "The name of the network interface for the Bastion host"
  type        = string
  default     = "bastionip-projectA-dev-southafricanorth"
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

variable "nsg_rules" {
  description = "The security rules for the network security group"
  type = map(object({
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string
  }))
  default = {
    "AllowSSH" = {
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "22"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    },
    "AllowHTTP" = {
      priority                   = 200
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "80"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  }
}
