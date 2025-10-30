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
    key                  = "dev/terraform.common.tfstate"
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
  source           = "../../modules/configuration"
  environment      = var.environment
  region           = var.region
  point_of_contact = var.point_of_contact
}

resource "azurerm_resource_group" "arg" {
  name     = "${module.config.azure_resource_group}001"
  location = var.location
  tags     = merge(module.config.azure_tags, {"function" = "${var.environment}ResourceGroup"})
}

resource "azurerm_key_vault" "kv" {
  name                = "${module.config.azure_keyvault}001"
  location            = var.location
  resource_group_name = "${module.config.azure_resource_group}001"
  sku_name            = var.kv_sku
  tenant_id           = data.azurerm_client_config.current.tenant_id
  tags                = merge(module.config.azure_tags, {"function" = "${var.environment}KeyVault"})

# Access policies can be defined below for setting permissions on KVs
  access_policy { 
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id

    key_permissions = [
      "Get", "List", "Create", "Delete", "Purge", "Restore"
    ]
    secret_permissions = [
      "Get", "List", "Set", "Delete", "Purge", "Restore"
    ]
    storage_permissions = [
      "Get", "List", "Set", "Delete", "Purge", "Restore"
    ]
   }
}

