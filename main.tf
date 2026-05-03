module "my_bucket" {
  source = "./modules/s3-bucket"

  bucket_name = var.bucket_name
  #kms_key_arn = var.kms_key_arn

  tags = {
    Environment = var.env
    Project     = var.app_name
  }
}