terraform {
  required_version = ">= 1.3.2"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.42.0"
    }
  }
}

# Provider AWS - despliega en la cuenta target
provider "aws" {
  region = "<AWS_REGION>"

  assume_role {
    role_arn = "<AWS_DEPLOYMENT_ROLE>"
  }

  default_tags {
    tags = {
      project = var.project_id
    }
  }
}




