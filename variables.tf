variable "search_service_endpoint" {
  type = string
}
variable "tenant_id" {
  type = string
}
variable "client_id" {
  type = string
}
variable "client_secret" {
  type = string
}
variable "index_name" {
  type = string
}
variable "fields" {
  description = "Azure AI Search index fields"
  type = list(object({
    name = string
    type = string

    key         = optional(bool)
    searchable  = optional(bool)
    filterable  = optional(bool)
    facetable   = optional(bool)
    retrievable = optional(bool)

    analyzer            = optional(string)
    dimensions          = optional(number)
    vectorSearchProfile = optional(string)
  }))
}
variable "vector_search" {
  description = "Azure AI Search vectorSearch configuration"
  type = object({
    algorithms = list(object({
      name = string
      kind = string

      hnswParameters = optional(object({
        metric = string
      }))
    }))

    profiles = list(object({
      name        = string
      algorithm   = string
      compression = optional(string)
    }))

    compressions = optional(list(object({
      name                = string
      kind                = string
      truncationDimension = number

      rescoringOptions = optional(object({
        enableRescoring      = bool
        defaultOversampling  = number
        rescoreStorageMethod = string
      }))
    })))
  })
}
variable "semantic" {
  description = "Azure AI Search semantic configuration"
  type = object({
    defaultConfiguration = string

    configurations = list(object({
      name = string

      prioritizedFields = object({
        titleField = optional(object({
          fieldName = string
        }))

        prioritizedContentFields = optional(list(object({
          fieldName = string
        })))

        prioritizedKeywordsFields = optional(list(object({
          fieldName = string
        })))
      })
    }))
  })
}
