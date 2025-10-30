terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">=2.59.0"
    }
  }

  backend "azurerm" {
    storage_account_name = "thecrypt"
    container_name       = "tfstate"
    key                  = "dev/terraform.app.tfstate"
    use_azuread_auth     = true
    subscription_id      = "82122a52-a31a-4040-8ea8-ec6fef3554db"
    tenant_id            = "fbd867a4-319e-4b84-be70-3a410c75b1fe"
  }

}
