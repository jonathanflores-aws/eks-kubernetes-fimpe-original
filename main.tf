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
  cluster_log_retention_days    = var.cluster_log_retention_days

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

# ===========================
# EC2 Instance 1 (optional)
# ===========================

module "ec2_instance_1" {
  source = "./modules/ec2-instance"
  count  = var.enable_ec2_instance_1 ? 1 : 0

  name                   = "${var.cluster_name}-${var.environment}-${var.ec2_instance_1_name}"
  instance_type          = var.ec2_instance_1_type
  ami_id                 = var.ec2_instance_1_ami
  subnet_id              = var.ec2_instance_1_subnet_id
  vpc_id                 = var.vpc_id
  root_volume_size       = var.ec2_instance_1_root_volume_size
  enable_additional_disk = var.ec2_instance_1_enable_additional_disk
  additional_disk_size   = var.ec2_instance_1_additional_disk_size

  tags = {
    Environment = var.environment
  }
}

# ===========================
# EC2 Instance 2 (optional)
# ===========================

module "ec2_instance_2" {
  source = "./modules/ec2-instance"
  count  = var.enable_ec2_instance_2 ? 1 : 0

  name                   = "${var.cluster_name}-${var.environment}-${var.ec2_instance_2_name}"
  instance_type          = var.ec2_instance_2_type
  ami_id                 = var.ec2_instance_2_ami
  subnet_id              = var.ec2_instance_2_subnet_id
  vpc_id                 = var.vpc_id
  root_volume_size       = var.ec2_instance_2_root_volume_size
  enable_additional_disk = var.ec2_instance_2_enable_additional_disk
  additional_disk_size   = var.ec2_instance_2_additional_disk_size

  tags = {
    Environment = var.environment
  }
}
