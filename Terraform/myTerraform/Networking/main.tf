terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">=4.50.0"
    }
  }

  backend "azurerm" {
    storage_account_name = "thecrypt"
    container_name       = "tfstate"
    key                  = "dev/terraform.networking.tfstate"
    use_azuread_auth     = true
    subscription_id      = "82122a52-a31a-4040-8ea8-ec6fef3554db"
    tenant_id            = "fbd867a4-319e-4b84-be70-3a410c75b1fe"
  }

}

provider "azurerm" {
  features {}
    subscription_id = var.sub_id
}
module "config" {
  source = "../../modules/configuration"
  region = var.region
  point_of_contact = var.point_of_contact
}

resource "azurerm_network_security_group" "nsg1" {
  name = "${module.config.azure_network_security_group}001"
  location = var.location
  resource_group_name = "${module.config.azure_resource_group}001"
}

resource "azurerm_virtual_network" "vnet1" {
  name = "${module.config.azure_virtual_network}001"
  location = var.location
  resource_group_name = "${module.config.azure_resource_group}001"
  address_space       = var.address_space

  subnet {
    name = "${module.config.azure_virtual_subnet}"
    address_prefixes = var.address_prefixes
    security_group = azurerm_network_security_group.nsg1.id
  }
}