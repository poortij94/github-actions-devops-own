
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }


provider "azurerm" {
  features {}

  subscription_id = var.subscription_id
}
 backend "azurerm" {
    resource_group_name  = "rg-azure-devops-tfstate"
    storage_account_name = "sttfstatezgzvcd"
    container_name       = "tfstate"
    key                  = "assignment-1-dev.tfstate"

    use_azuread_auth = true
  }
