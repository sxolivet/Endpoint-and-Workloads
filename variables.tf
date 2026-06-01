# Splunk

variable "hec_token" {
  description = "The HEC token for Roche's Splunk"
  type        = string
  sensitive   = true
}

variable "hec_cf_access_client_id" {
  description = "CloudFlare CF-Access-Client-Id value for Splunk"
  type        = string
  sensitive   = true
}

variable "hec_cf_access_client_secret" {
  description = "CloudFlare CF-Access-Client-Secret value for Splunk"
  type        = string
  sensitive   = true
}
