terraform {
  required_version = "1.14.3"

  required_providers {
    aws = {
      version = "4.0.0"
    }
  }
}

provider "aws" {
  region = var.region
}