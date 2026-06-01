terraform {
  required_providers {
    zentral = {
      source  = "zentralopensource/zentral"
      version = "0.1.68"
    }
  }
  backend "http" {
    address        = "https://hlrmcos.zentral.cloud/api/terraform/backend/config/"
    lock_address   = "https://hlrmcos.zentral.cloud/api/terraform/backend/config/lock/"
    unlock_address = "https://hlrmcos.zentral.cloud/api/terraform/backend/config/lock/"
    lock_method    = "POST"
    unlock_method  = "DELETE"
  }
}
