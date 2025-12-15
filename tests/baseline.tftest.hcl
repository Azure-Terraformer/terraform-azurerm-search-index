provider "azurerm" {
  features {}
  resource_provider_registrations = "none"
  subscription_id                 = ""
}

# Provision the AKS Cluster
run "provision" {

  command = apply

  module {
    source = "./examples/baseline"
  }

  variables {
    search = {
      name           = "srch-bar"
      resource_group = "rg-foo"
    }
    keyvault = {
      name           = "kv-bar"
      resource_group = "rg-foo"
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
