terraform {
  backend "s3" {
    key            = "<TF_STATE_PATH>"
    region         = "<AWS_BACKEND_REGION>"
    bucket         = "<AWS_STATE_BUCKET>"
    use_lockfile   = true
    assume_role = {
      role_arn = "<AWS_BACKEND_ROLE>"
    }
  }
}