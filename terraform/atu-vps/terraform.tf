terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.14"
    }

    ovh = {
      source  = "ovh/ovh"
      version = "~> 2.8"
    }

    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.1"
    }
  }

  required_version = ">= 1.13"

  backend "s3" {
    bucket       = "nasus-tfstate"
    region       = "eu-central-1"
    key          = "atu-infrastructure/terraform/atu-vps/terraform.tfstate"
    use_lockfile = true
  }
}

provider "aws" {
  region = "eu-central-1"
}

provider "ovh" {
  endpoint           = "ovh-eu"
  application_key    = var.ovh_application_key
  application_secret = var.ovh_application_secret
  consumer_key       = var.ovh_consumer_key
}
