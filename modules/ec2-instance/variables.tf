variable "name" {
  type        = string
  description = "Name of the EC2 instance"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type"
  default     = "t3.medium"
}

variable "ami_id" {
  type        = string
  description = "AMI ID for the EC2 instance"
}

variable "subnet_id" {
  type        = string
  description = "Subnet ID where the instance will be deployed"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID for the security group"
}

variable "root_volume_size" {
  type        = number
  description = "Size in GB for the root volume"
  default     = 30
}

variable "root_volume_type" {
  type        = string
  description = "Type of the root volume"
  default     = "gp3"
}

variable "enable_additional_disk" {
  type        = bool
  description = "Whether to attach an additional EBS volume"
  default     = false
}

variable "additional_disk_size" {
  type        = number
  description = "Size in GB for the additional EBS volume"
  default     = 50
}

variable "additional_disk_type" {
  type        = string
  description = "Type of the additional EBS volume"
  default     = "gp3"
}

variable "additional_disk_device_name" {
  type        = string
  description = "Device name for the additional EBS volume"
  default     = "/dev/xvdf"
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to resources"
  default     = {}
}
