terraform {
    required_providers{
        aws = {
            version = ">= 2.7.0"
            source = "hashicorp/aws"
        }
    }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "meu_bucket" {
  bucket = "bucket-para-salvar-o-estado-lima-20251027"
  tags = {
    Name = "bucket-para-salvar-o-estado"
    Environment = "Dev"
  }
}