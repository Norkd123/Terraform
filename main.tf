terraform {                        # settings for Terraform
  required_providers {             # plugins needed
    azurerm = {
      source  = "hashicorp/azurerm"  # where to get it
      version = "=5.0.0"             # exactly this version
    }
  }
}

provider "azurerm" {               # set up the Azure plugin
  features {}                      # required; empty = defaults
}

resource "azurerm_resource_group" "example" {
  name     = "example-resources"   # name in Azure
  location = "West Europe"         # region
}

resource "azurerm_virtual_network" "example" {
  name                = "example-network"
  resource_group_name = azurerm_resource_group.example.name
  location            = azurerm_resource_group.example.location
  address_space       = ["10.0.0.0/16"]
}