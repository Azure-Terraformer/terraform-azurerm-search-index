output "create_index_status_code" {
  value = terracurl_request.create_search_index.status_code
}

output "create_index_response_raw" {
  value = terracurl_request.create_search_index.response
}

output "create_index_error_message" {
  value = try(jsondecode(terracurl_request.create_search_index.response).error.message, null)
}
