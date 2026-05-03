variable "bucket_name" {
  type        = string
  description = "The buckets name"
}

#variable "kms_key_arn" {
#  type        = string
#  description = "KMS Key ARN to encrypt s3 bucket"
#}


variable "app_name" {
  type        = string
  description = "App Name"
}


variable "env" {
  type        = string
  description = "Environment Name"
}
