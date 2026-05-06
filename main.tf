# ===========================
# EKS Cluster
# ===========================

module "eks_cluster" {
  source = "./modules/eks-cluster"

  cluster_name        = "${var.cluster_name}-${var.environment}"
  cluster_version     = var.cluster_version
  vpc_id              = var.vpc_id
  private_subnet_ids  = var.private_subnet_ids
  node_instance_types = var.node_instance_types
  node_desired_size   = var.node_desired_size
  node_min_size       = var.node_min_size
  node_max_size       = var.node_max_size
  node_disk_size      = var.node_disk_size
  node_ami_type       = var.node_ami_type
  ebs_kms_key_arn     = var.ebs_kms_key_arn
  sso_admin_role_name = var.sso_admin_role_name
  env                 = var.environment

  enable_log_api                = var.enable_log_api
  enable_log_audit              = var.enable_log_audit
  enable_log_authenticator      = var.enable_log_authenticator
  enable_log_controller_manager = var.enable_log_controller_manager
  enable_log_scheduler          = var.enable_log_scheduler

  tags = {
    Environment = var.environment
  }
}

# ===========================
# EKS Addons (ALB Controller)
# ===========================

module "eks_addons" {
  source = "./modules/eks-addons"

  cluster_name    = module.eks_cluster.cluster_name
  cluster_version = var.cluster_version
  vpc_id          = var.vpc_id
  alb_subnet_ids = var.alb_subnet_ids
  env            = var.environment

  enable_cloudwatch_observability = var.enable_cloudwatch_observability
  enable_ebs_csi_driver           = var.enable_ebs_csi_driver
  enable_efs_csi_driver           = var.enable_efs_csi_driver

  tags = {
    Environment = var.environment
  }
}
