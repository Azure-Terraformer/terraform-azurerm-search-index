variable "search" {
  description = "Azure Search Service details"
  type = object({
    name           = string
    resource_group = string
  })
}
variable "keyvault" {
  description = "KeyVault details where Search Service credentials are stored"
  type = object({
    name           = string
    resource_group = string
  })
}
variable "secrets" {
  type        = map(string)
  description = "Map of secrets to be stored in Key Vault"
  default = {
    client_id     = "search-app-client-id"
    client_secret = "search-app-client-secret"
  }
}
