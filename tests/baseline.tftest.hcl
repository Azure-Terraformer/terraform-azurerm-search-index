provider "azurerm" {
  features {}
  resource_provider_registrations = "none"
  subscription_id                 = "f716a567-edba-413c-baf4-52b493c5b8f9"
}

# Provision the AKS Cluster
run "provision" {

  command = apply

  module {
    source = "./examples/baseline"
  }

  variables {
    search = {
      name           = "srch-6aic84gsro"
      resource_group = "rg-ro-contract-engine-backend-dev-westus3"
    }
    keyvault = {
      name           = "kv-z826obfd"
      resource_group = "rg-ro-contract-engine-devops-dev-shared"
    }
    secrets = {
      client_id     = "search-app-client-id"
      client_secret = "search-app-client-secret"
    }
  }

  providers = {
    azurerm = azurerm
  }

}
