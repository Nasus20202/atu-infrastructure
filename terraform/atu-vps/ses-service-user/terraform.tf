terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.14"
    }
  }

  required_version = ">= 1.13"

  backend "s3" {
    bucket       = "nasus-tfstate"
    region       = "eu-central-1"
    key          = "atu-infrastructure/terraform/atu-vps/ses-service-user/terraform.tfstate"
    use_lockfile = true
  }
}

provider "aws" {
  region = "eu-central-1"
}
