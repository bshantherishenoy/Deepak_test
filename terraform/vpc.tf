module "vpc" {
source = "terraform-aws-modules/vpc/aws"
version = "5.8.1"


name = "${var.project_name}-vpc"
cidr = var.vpc_cidr


azs = var.azs
public_subnets = [for i in range(length(var.azs)) : cidrsubnet(var.vpc_cidr, 4, i)]
private_subnets = [for i in range(length(var.azs)) : cidrsubnet(var.vpc_cidr, 4, i + 8)]


enable_nat_gateway = true
single_nat_gateway = true
enable_dns_hostnames = true
enable_dns_support = true
}