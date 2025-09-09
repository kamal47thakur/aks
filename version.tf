# versions.tf
terraform {
  required_version = ">= 1.5.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.115" # or your pinned version
    }
  }
}

provider "azurerm" {
  features {}
}

