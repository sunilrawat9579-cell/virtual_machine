terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "nextops-backend-rg"
    storage_account_name = "nextopstfstate123"
    container_name       = "tfstate"
    key                  = "dev.terraform.tfstate"
  }

}

provider "azurerm" {
  features {

  }
}