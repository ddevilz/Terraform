terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.52.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6.3"
    }
  }
  backend "azurerm" {
    resource_group_name  = "StorageAccount.ResourceGroup"
    storage_account_name = "rg-deva-dev"
    container_name       = "stcwywbhjn"
    key                  = "observability.tfstate"
  }
}

provider "azurerm" {
  features {}
}
