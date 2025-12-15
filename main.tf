resource "terracurl_request" "create_search_index" {
  name   = var.index_name
  method = "POST"
  url    = "${var.search_service_endpoint}/indexes?api-version=2025-09-01"

  headers = {
    Authorization = "Bearer ${local.aad_access_token}"
    Content-Type  = "application/json"
  }

  # The request body is exactly the JSON you provided
  request_body = jsonencode({
    name         = var.index_name
    fields       = var.fields
    vectorSearch = var.vector_search
    semantic     = var.semantic
  })

  # Accept 201/200 as success
  response_codes = [200, 201]

  # Ensure the token is available first (if it’s another terracurl_request)
  # depends_on = [terracurl_request.aad_token]

  # --- Destroy semantics: DELETE the index
  destroy_method = "DELETE"
  destroy_url    = "${var.search_service_endpoint}/indexes/${local.index_name}?api-version=2023-11-01"
  destroy_headers = {
    Authorization = "Bearer ${local.aad_access_token}"
  }

  lifecycle {
    ignore_changes = [
      headers,
      destroy_headers
    ]
  }
}
