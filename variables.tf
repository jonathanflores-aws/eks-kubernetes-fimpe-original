variable "cluster_name" {
  type        = string
  description = "Cluster Name"
  default     = "<cluster_name>"
}

variable "environment" {
  type        = string
  description = "Environment Name"
  default     = "<environment>"
}

variable "project_id" {
  type        = string
  description = "project_id"
  default     = "<project_id>"
}

# ===========================
# Networking
# ===========================

variable "vpc_id" {
  type        = string
  description = "VPC ID where the EKS cluster will be deployed"
  default     = "<vpc_id>"
}

variable "private_subnet_ids" {
  type        = string
  description = "Comma-separated list of private subnet IDs for EKS worker nodes"
  default     = "<private_subnet_ids>"
}

variable "alb_subnet_ids" {
  type        = string
  description = "Comma-separated list of subnet IDs for the internal ALB"
  default     = "<alb_subnet_ids>"
}

# ===========================
# EKS
# ===========================

variable "cluster_version" {
  type        = string
  description = "Kubernetes version for the EKS cluster"
  default     = "<cluster_version>"
}

variable "node_instance_types" {
  type        = string
  description = "Comma-separated instance types for the managed node group"
  default     = "<node_instance_types>"
}

variable "node_desired_size" {
  type        = number
  description = "Desired number of worker nodes"
  default     = "<node_desired_size>"
}

variable "node_min_size" {
  type        = number
  description = "Minimum number of worker nodes"
  default     = "<node_min_size>"
}

variable "node_max_size" {
  type        = number
  description = "Maximum number of worker nodes"
  default     = "<node_max_size>"
}

variable "node_disk_size" {
  type        = number
  description = "Disk size in GB for worker nodes"
  default     = "<node_disk_size>"
}

variable "node_ami_type" {
  type        = string
  description = "AMI type for the managed node group"
  default     = "<node_ami_type>"
}
