terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"

    }
  }
}

module "vpc" {
  source = "./vpc"
}

module "eks" {
  source = "./eks"
  depends_on = [module.vpc]
}