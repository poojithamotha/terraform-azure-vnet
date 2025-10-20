terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=4.1.0"
    }
  }
}

# Configure the Microsoft Azure Provider
provider "azurerm" {
# This is only required when the User, Service Principal, or Identity running Terraform lacks the permissions to register Azure Resource Providers.  
  resource_provider_registrations = "none" # make this step comment/remove before running the code, because it won't try to connect Azure
  features {}


    # add your authentication details
  subscription_id = "XXXX-XXXX-XXXX-XXXX"
  client_id = "XXXX-XXXX-XXXX-XXXX"
  client_secret = "XXXX-XXXX-XXXX-XXXX"
  tenant_id = "XXXX-XXXX-XXXX-XXXX"
}

resource "azurerm_resource_group" "rg1" {
  name     = "SampleRG"
  location = "East US"
}

resource "azurerm_virtual_network" "vnet1" {
  name                = "SampleVNet"
  location            = azurerm_resource_group.rg1.location
  resource_group_name = azurerm_resource_group.rg1.name
  address_space       = ["10.0.0.0/16"]
}

resource "azurerm_subnet" "subnet1" {
  name                 = "SampleSubnet"
  resource_group_name  = azurerm_resource_group.rg1.name
  virtual_network_name = azurerm_virtual_network.vnet1.name
  address_prefixes     = ["10.0.1.0/24"]
}