resource "zentral_store" "splunk" {
  name        = "Splunk"
  description = "Roche's Splunk"
  backend     = "SPLUNK"
  splunk = {
    hec_url   = "https://URL/hec"
    hec_token = var.hec_token
    hec_extra_headers = [
      {
        name  = "CF-Access-Client-Id"
        value = var.hec_cf_access_client_id
      },
      {
        name  = "CF-Access-Client-Secret"
        value = var.hec_cf_access_client_secret
      },
    ]
    hec_index  = "INDEX"
    hec_source = "http:zentral_cloud"
    batch_size = 100
  }
}
