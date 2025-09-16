terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.100.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "d1b4d067-63b7-43c2-b82a-b07b2df67868"
  tenant_id       = "e994072b-523e-4bfe-86e2-442c5e10b244"
}