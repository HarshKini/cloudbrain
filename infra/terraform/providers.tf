provider "aws" {
  region  = var.aws_region
  profile = var.aws_profile
  default_tags {
    tags = {
      Project   = "CloudBrain"
      ManagedBy = "Terraform"
      Owner     = "HarshKini"
      Env       = var.environment
    }
  }
}
