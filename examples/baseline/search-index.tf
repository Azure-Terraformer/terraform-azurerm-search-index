module "index" {
  source = "../../"

  search_service_endpoint = "https://${data.azurerm_search_service.main.name}.search.windows.net"
  tenant_id               = data.azurerm_client_config.current.tenant_id
  client_id               = data.azurerm_key_vault_secret.search_client_id.value
  client_secret           = data.azurerm_key_vault_secret.search_client_secret.value

  index_name = "tftest-index"
  request_body = jsonencode({
    name = "tftest-index"

    fields = [
      { name = "id", type = "Edm.String", key = true },
      { name = "tenantId", type = "Edm.String", filterable = true, facetable = true },
      { name = "documentId", type = "Edm.String", filterable = true, facetable = true },
      { name = "providerId", type = "Edm.String", filterable = true, facetable = true },
      { name = "payerId", type = "Edm.String", filterable = true, facetable = true },
      { name = "category", type = "Edm.String", filterable = true, facetable = true },
      { name = "content", type = "Edm.String", searchable = true, analyzer = "en.lucene" },
      { name = "sourcepage", type = "Edm.String", filterable = true, facetable = true },
      { name = "sourcefile", type = "Edm.String", filterable = true, facetable = true },
      { name = "storageUrl", type = "Edm.String", filterable = true },

      { name = "oids", type = "Collection(Edm.String)", filterable = true },
      { name = "groups", type = "Collection(Edm.String)", filterable = true },

      {
        name                = "contentVector"
        type                = "Collection(Edm.Single)"
        searchable          = true
        retrievable         = false
        dimensions          = 1536
        vectorSearchProfile = "contentVector-profile"
      }
    ]
    vectorSearch = {
      algorithms = [
        { name = "hnsw_config", kind = "hnsw", hnswParameters = { metric = "cosine" } }
      ]
      profiles = [
        {
          name        = "contentVector-profile"
          algorithm   = "hnsw_config"
          compression = "contentVector-compression"
        }
      ]
      compressions = [
        {
          name                = "contentVector-compression"
          kind                = "binaryQuantization"
          truncationDimension = 1024
          rescoringOptions = {
            enableRescoring      = true
            defaultOversampling  = 10
            rescoreStorageMethod = "preserveOriginals"
          }
        }
      ]
    }
    semantic = {
      defaultConfiguration = "default"
      configurations = [
        {
          name = "default"
          prioritizedFields = {
            titleField               = { fieldName = "sourcepage" }
            prioritizedContentFields = [{ fieldName = "content" }]
          }
        }
      ]
    }
  })

}
