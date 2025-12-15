data "azurerm_client_config" "current" {}

# KeyVault - Where the Service Principal with access to the Search service credentials are stored
data "azurerm_key_vault" "main" {
  name                = var.keyvault.name
  resource_group_name = var.keyvault.resource_group_name
}

data "azurerm_key_vault_secret" "search_client_id" {
  name         = var.secrets["client_id"]
  key_vault_id = data.azurerm_key_vault.main.id
}

data "azurerm_key_vault_secret" "search_client_secret" {
  name         = var.secrets["client_secret"]
  key_vault_id = data.azurerm_key_vault.main.id
}

# Search Service
data "azurerm_search_service" "main" {
  name                = var.search.name
  resource_group_name = var.search.resource_group
}
