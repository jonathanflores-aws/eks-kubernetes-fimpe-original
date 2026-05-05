variable "cluster_name" {
  type        = string
  description = "EKS cluster name"
}

variable "cluster_version" {
  type        = string
  description = "Kubernetes version for addon version resolution"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID"
}

variable "alb_subnet_ids" {
  type        = list(string)
  description = "Subnet IDs for the internal ALB"
}

variable "env" {
  type        = string
  description = "Environment name"
}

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

variable "tags" {
  type        = map(string)
  description = "Tags to apply to resources"
  default     = {}
}
