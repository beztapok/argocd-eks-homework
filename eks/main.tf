data "terraform_remote_state" "vpc" {
  backend = "local"
  config = { path = "../vpc/terraform.tfstate" }
}

module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.0"

  cluster_name    = "mlops-eks"
  cluster_version = "1.31"

  enable_cluster_creator_admin_permissions = true
  authentication_mode                      = "API_AND_CONFIG_MAP"

  cluster_endpoint_public_access = true

  vpc_id     = data.terraform_remote_state.vpc.outputs.vpc_id
  subnet_ids = data.terraform_remote_state.vpc.outputs.private_subnets

  eks_managed_node_groups = {
    cpu_nodes_v4 = {
      instance_types = ["t3.micro"] 
      min_size = 6
      max_size = 6
      desired_size = 6
    }
  }
}