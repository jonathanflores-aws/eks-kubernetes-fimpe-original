variable "cluster_name" {
  type        = string
  description = "Name of the EKS cluster"
}

variable "cluster_version" {
  type        = string
  description = "Kubernetes version"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Private subnet IDs for the EKS cluster and worker nodes"
}

variable "node_instance_types" {
  type        = list(string)
  description = "Instance types for managed node group"
}

variable "node_desired_size" {
  type        = number
  description = "Desired number of nodes"
}

variable "node_min_size" {
  type        = number
  description = "Minimum number of nodes"
}

variable "node_max_size" {
  type        = number
  description = "Maximum number of nodes"
}

variable "node_disk_size" {
  type        = number
  description = "Disk size in GB"
}

variable "node_ami_type" {
  type        = string
  description = "AMI type for managed node group"
}

variable "env" {
  type        = string
  description = "Environment name"
}

variable "ebs_kms_key_arn" {
  type        = string
  description = "ARN of the KMS key used for EBS default encryption"
  default     = ""
}

variable "sso_admin_role_name" {
  type        = string
  description = "Name of the SSO permission set role (without the random suffix)"
  default     = "AWSReservedSSO_Fimpe-Administrator"
}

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

variable "tags" {
  type        = map(string)
  description = "Tags to apply to resources"
  default     = {}
}
