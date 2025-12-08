terraform {
  backend "s3" {
    bucket = "saintdecadecloud1"
    key    = "saintdecade/prodution/terraform.tfstate"
    region = "us-east-1"
  }
}