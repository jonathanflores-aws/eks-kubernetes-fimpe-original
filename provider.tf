terraform {
  required_version = ">= 1.3.2"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.42.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.35.0"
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

# Provider Kubernetes - se autentica contra el cluster EKS
provider "kubernetes" {
  host                   = module.eks_cluster.cluster_endpoint
  cluster_ca_certificate = base64decode(module.eks_cluster.cluster_certificate_authority)

  exec {
    api_version = "client.authentication.k8s.io/v1beta1"
    command     = "aws"
    args        = ["eks", "get-token", "--cluster-name", module.eks_cluster.cluster_name, "--role-arn", "<AWS_DEPLOYMENT_ROLE>"]
  }
}




