variable "subnet_id" {
  type = string
}

variable "security_group_id" {
  type = string
}

variable "instance_type" {
  type    = string
  default = "t3.micro" # Free Tier
}

variable "key_name" {
  type = string
}

variable "name" {
  type    = string
  default = "HelloStreamlit"
}

variable "github_repo" {
  type    = string
  default = "https://github.com/vilimons/ec2_deploy_dashboard.git"
}
