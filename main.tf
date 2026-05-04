# ===========================
# EKS Cluster
# ===========================

module "eks_cluster" {
  source = "./modules/eks-cluster"

  cluster_name        = "${var.cluster_name}-${var.environment}"
  cluster_version     = var.cluster_version
  vpc_id              = var.vpc_id
  private_subnet_ids  = split(",", var.private_subnet_ids)
  node_instance_types = split(",", var.node_instance_types)
  node_desired_size   = var.node_desired_size
  node_min_size       = var.node_min_size
  node_max_size       = var.node_max_size
  node_disk_size      = var.node_disk_size
  node_ami_type       = var.node_ami_type
  env                 = var.environment

  tags = {
    Environment = var.environment
    Project     = var.project_id
  }
}

# ===========================
# EKS Addons (ALB Controller)
# ===========================

module "eks_addons" {
  source = "./modules/eks-addons"

  cluster_name   = module.eks_cluster.cluster_name
  vpc_id         = var.vpc_id
  alb_subnet_ids = split(",", var.alb_subnet_ids)
  env            = var.environment

  tags = {
    Environment = var.environment
    Project     = var.project_id
  }
}
