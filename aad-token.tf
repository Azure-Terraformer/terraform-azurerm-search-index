resource "time_rotating" "aad_tick" {
  rotation_minutes = 45
}

resource "terracurl_request" "aad_token" {
  name   = "get-token"
  method = "POST"
  url    = "https://login.microsoftonline.com/${var.tenant_id}/oauth2/v2.0/token"

  headers = {
    Content-Type = "application/x-www-form-urlencoded"
    Tick         = time_rotating.aad_tick.rfc3339
  }

  # x-www-form-urlencoded body
  request_body = join("&", [
    "grant_type=client_credentials",
    "client_id=${var.client_id}",
    "client_secret=${urlencode(var.client_secret)}",
    "scope=${urlencode("https://search.azure.com/.default")}"
  ])

  response_codes = [200]
}

locals {
  aad_access_token = try(jsondecode(terracurl_request.aad_token.response).access_token, null)
}
