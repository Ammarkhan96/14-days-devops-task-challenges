
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

module "dev_environment" {
  source = "./modules/file"

  filename = "${path.module}/dev-config.txt"
  content  = "Development Environment"
}

module "production_environment" {
  source = "./modules/file"

  filename = "${path.module}/production-config.txt"
  content  = "Production Environment"
}
