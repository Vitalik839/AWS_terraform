terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
  default_tags {
    tags = {
      Owner   = var.student_name
      Variant = var.variant_no
      Project = "Lab3-Terraform"
    }
  }
}