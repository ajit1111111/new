terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.62.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "sam"
    storage_account_name = "ranakastorage"
    container_name       = "jafa"
    key                  = "terra.tfstate"
  }
}

provider "azurerm" {
  features {}
  subscription_id = "e2027656-21eb-4692-9529-fcd972b35db2"
}