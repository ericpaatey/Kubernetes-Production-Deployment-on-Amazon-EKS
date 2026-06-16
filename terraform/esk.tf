module "eks" {

  source = "terraform-aws-modules/eks/aws"

  cluster_name = "eks-production-cluster"

  cluster_version = "1.30"

  subnet_ids = module.vpc.private_subnets

  vpc_id = module.vpc.vpc_id

  eks_managed_node_groups = {

    worker = {

      min_size     = 2
      max_size     = 5
      desired_size = 2

      instance_types = ["t3.medium"]
    }
  }
}