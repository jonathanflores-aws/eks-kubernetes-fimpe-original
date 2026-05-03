variable "bucket_name" {
  description = "Name of the S3 bucket"
  type        = string
}

#variable "kms_key_arn" {
#  description = "KMS Key ARN for encryption"
#  type        = string
#}

variable "tags" {
  description = "Tags for the bucket"
  type        = map(string)
  default     = {}
}