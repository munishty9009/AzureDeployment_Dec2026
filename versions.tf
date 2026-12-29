
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=5.0.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "TfStateFiles"
    storage_account_name = "tfstatefiles2610"
    container_name       = "tfstatefiles"
    key                  = "terraform.tfstate"
    use_oidc             = true
    use_azuread_auth     = true
  }
}

# Configure the Microsoft Azure Provider
provider "azurerm" {
  features {}
  subscription_id="63005981-e3cf-42a9-b016-6a3f5842abab"
  resource_providers_to_register = ["Microsoft.OperationalInsights"]
  resource_providers_to_register = ["Microsoft.KeyVault"]
}
