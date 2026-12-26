terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=5.16.0"
    }
  }
}

# Configure the Microsoft Azure Provider
provider "azurerm" {
  features {}
}



git remote add origin https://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@github.com/Ibrahim-8805/terraform-azure-projectA.git