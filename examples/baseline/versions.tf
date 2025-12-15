terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.38.0"
    }
    time = {
      source  = "hashicorp/time"
      version = "~> 0.13.1"
    }
    terracurl = {
      source  = "devops-rob/terracurl"
      version = "~> 2.1"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "f716a567-edba-413c-baf4-52b493c5b8f9"
}
