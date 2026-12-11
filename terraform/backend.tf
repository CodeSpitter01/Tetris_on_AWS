# Remote backend for quick access using  {{ S3 }}
terraform {
  backend "s3" {
    bucket = "play-all-day-long-007"
    key = "terraform.tfstate"
    region = "ap-southeast-2"
    use_lockfile = true
  }
}
