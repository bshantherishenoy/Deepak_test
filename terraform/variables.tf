variable "project_name" { type = string default = "super-mario" }
variable "aws_region" { type = string default = "ap-south-1" }
variable "vpc_cidr" { type = string default = "10.0.0.0/16" }
variable "azs" { type = list(string) default = ["ap-south-1a", "ap-south-1b", "ap-south-1c"] }


# Node group
variable "instance_types" { type = list(string) default = ["t3.medium"] }
variable "desired_size" { type = number default = 2 }
variable "min_size" { type = number default = 2 }
variable "max_size" { type = number default = 4 }


# ECR repo name
variable "ecr_repo_name" { type = string default = "super-mario" }