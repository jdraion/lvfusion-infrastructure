terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate"
    storage_account_name = "rtclabtfstate"
    container_name       = "tfstate"
    key                  = "aiservices.tfstate"
  }

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 4.59.0"
    }

    azuread = {
      source  = "hashicorp/azuread"
      version = ">= 3.7.0"
    }
  }
}

provider "azurerm" {
  features {}

  subscription_id = "2b224933-e1dc-48de-90fa-6b80b6e21125"
}
