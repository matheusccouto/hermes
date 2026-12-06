terraform {
  required_version = ">= 1.5.0"

  required_providers {
    hostinger = {
      source  = "hostinger/hostinger"
      version = "~> 0.1.22"
    }
  }

  cloud {
    hostname     = "app.terraform.io"
    organization = "matheusccouto"

    workspaces {
      name = "hermes"
    }
  }
}

provider "hostinger" {
  api_token = var.hostinger_api_token
}
