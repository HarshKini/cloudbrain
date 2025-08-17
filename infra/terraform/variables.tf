variable "aws_region" {
  type        = string
  description = "AWS region"
  default     = "ap-south-1"
}

variable "aws_profile" {
  type        = string
  description = "AWS CLI profile"
  default     = "cloudbrain"
}

variable "environment" {
  type        = string
  description = "env name"
  default     = "dev"
}

variable "use_nat_gateway" {
  type        = bool
  description = "Create NAT GW (costly). Default false."
  default     = false
}

variable "ec2_instance_type" {
  type    = string
  default = "t3.medium" # good for K3s later
}

variable "github_owner" {
  type        = string
  description = "Your GitHub username/org"
  default     = "HarshKini"
}

variable "github_repo" {
  type        = string
  description = "Repo name that will deploy"
  default     = "cloudbrain"
}
