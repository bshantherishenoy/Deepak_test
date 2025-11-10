module "eks" {
source = "terraform-aws-modules/eks/aws"
version = "20.24.0"


cluster_name = "${var.project_name}-eks"
cluster_version = "1.30"


vpc_id = module.vpc.vpc_id
subnet_ids = module.vpc.private_subnets
enable_cluster_creator_admin_permissions = true


eks_managed_node_groups = {
default = {
instance_types = var.instance_types
desired_size = var.desired_size
min_size = var.min_size
max_size = var.max_size
}
}
}


# For kubernetes provider auth
data "aws_eks_cluster" "this" { name = module.eks.cluster_name }