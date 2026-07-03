terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  cloud {
    organization = "oddshare-infra"

    workspaces {
      name = "s3-webapp-test"
    }
  }
}

provider "aws" {
  region = var.region
}

module "s3-webapp" {
  source  = "app.terraform.io/oddshare-infra/s3-webapp/aws"
  version = "1.0.0"

  name   = var.name
  region = var.region
  prefix = var.prefix
}
