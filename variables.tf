variable "cluster_name" {
  type        = string
  description = "Cluster Name"
}

variable "environment" {
  type        = string
  description = "Environment Name"
}

variable "project_id" {
  type        = string
  description = "project_id"
}

# ===========================
# Networking
# ===========================

variable "vpc_id" {
  type        = string
  description = "VPC ID where the EKS cluster will be deployed"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "List of private subnet IDs for EKS worker nodes"
}

variable "alb_subnet_ids" {
  type        = list(string)
  description = "List of subnet IDs for the internal ALB (can be different private subnets)"
}

# ===========================
# EKS
# ===========================

variable "cluster_version" {
  type        = string
  description = "Kubernetes version for the EKS cluster"
  default     = "1.32"
}

variable "node_instance_types" {
  type        = list(string)
  description = "Instance types for the managed node group"
  default     = ["t3.medium"]
}

variable "node_desired_size" {
  type        = number
  description = "Desired number of worker nodes"
  default     = 2
}

variable "node_min_size" {
  type        = number
  description = "Minimum number of worker nodes"
  default     = 1
}

variable "node_max_size" {
  type        = number
  description = "Maximum number of worker nodes"
  default     = 4
}

variable "node_disk_size" {
  type        = number
  description = "Disk size in GB for worker nodes"
  default     = 50
}

variable "node_ami_type" {
  type        = string
  description = "AMI type for the managed node group"
  default     = "AL2023_x86_64_STANDARD"
}

variable "ebs_kms_key_arn" {
  type        = string
  description = "ARN of the KMS key used for EBS default encryption in the workload account"
  default     = ""
}

variable "sso_admin_role_name" {
  type        = string
  description = "Name of the SSO permission set role (without the random suffix)"
  default     = "AWSReservedSSO_Fimpe-Administrator"
}

# ===========================
# Optional Addons
# ===========================

variable "enable_cloudwatch_observability" {
  type        = bool
  description = "Enable CloudWatch Observability addon"
  default     = false
}

variable "enable_ebs_csi_driver" {
  type        = bool
  description = "Enable EBS CSI Driver addon"
  default     = false
}

variable "enable_efs_csi_driver" {
  type        = bool
  description = "Enable EFS CSI Driver addon"
  default     = false
}

# ===========================
# Cluster Logging
# ===========================

variable "enable_log_api" {
  type        = bool
  description = "Enable EKS API server logs"
  default     = false
}

variable "enable_log_audit" {
  type        = bool
  description = "Enable EKS audit logs"
  default     = true
}

variable "enable_log_authenticator" {
  type        = bool
  description = "Enable EKS authenticator logs"
  default     = true
}

variable "enable_log_controller_manager" {
  type        = bool
  description = "Enable EKS controller manager logs"
  default     = false
}

variable "enable_log_scheduler" {
  type        = bool
  description = "Enable EKS scheduler logs"
  default     = false
}

variable "cluster_log_retention_days" {
  type        = number
  description = "Number of days to retain EKS cluster logs in CloudWatch"
  default     = 7
}

# ===========================
# EC2 Instances (optional)
# ===========================

variable "enable_ec2_instance_1" {
  type        = bool
  description = "Enable first EC2 instance"
  default     = false
}

variable "ec2_instance_1_name" {
  type        = string
  description = "Name for the first EC2 instance"
  default     = "instance-1"
}

variable "ec2_instance_1_type" {
  type        = string
  description = "Instance type for the first EC2 instance"
  default     = "t3.medium"
}

variable "ec2_instance_1_ami" {
  type        = string
  description = "AMI ID for the first EC2 instance"
  default     = ""
}

variable "ec2_instance_1_subnet_id" {
  type        = string
  description = "Subnet ID for the first EC2 instance"
  default     = ""
}

variable "ec2_instance_1_root_volume_size" {
  type        = number
  description = "Root volume size in GB for the first EC2 instance"
  default     = 30
}

variable "ec2_instance_1_enable_additional_disk" {
  type        = bool
  description = "Enable additional disk for the first EC2 instance"
  default     = false
}

variable "ec2_instance_1_additional_disk_size" {
  type        = number
  description = "Additional disk size in GB for the first EC2 instance"
  default     = 50
}

variable "enable_ec2_instance_2" {
  type        = bool
  description = "Enable second EC2 instance"
  default     = false
}

variable "ec2_instance_2_name" {
  type        = string
  description = "Name for the second EC2 instance"
  default     = "instance-2"
}

variable "ec2_instance_2_type" {
  type        = string
  description = "Instance type for the second EC2 instance"
  default     = "t3.medium"
}

variable "ec2_instance_2_ami" {
  type        = string
  description = "AMI ID for the second EC2 instance"
  default     = ""
}

variable "ec2_instance_2_subnet_id" {
  type        = string
  description = "Subnet ID for the second EC2 instance"
  default     = ""
}

variable "ec2_instance_2_root_volume_size" {
  type        = number
  description = "Root volume size in GB for the second EC2 instance"
  default     = 30
}

variable "ec2_instance_2_enable_additional_disk" {
  type        = bool
  description = "Enable additional disk for the second EC2 instance"
  default     = false
}

variable "ec2_instance_2_additional_disk_size" {
  type        = number
  description = "Additional disk size in GB for the second EC2 instance"
  default     = 50
}
