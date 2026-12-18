
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }
}

provider "aws" {
  # Configuration options
}

# Documentation part ( where did we take it from )
# https://registry.terraform.io/providers/hashicorp/aws/latest
