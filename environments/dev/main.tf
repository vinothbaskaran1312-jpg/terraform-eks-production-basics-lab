terraform {
  backend "s3" {
    bucket       = "terraform-state-244203483812-ap-south-1"
    key          = "eks-production-basics/dev/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 5.0"

  name = "eks-production-basics-vpc"
  cidr = "10.80.0.0/16"

  azs = [
    "ap-south-1a",
    "ap-south-1b",
  ]

  public_subnets = [
    "10.80.1.0/24",
    "10.80.2.0/24",
  ]

  private_subnets = [
    "10.80.11.0/24",
    "10.80.12.0/24",
  ]

  enable_nat_gateway = true
  single_nat_gateway = true

  enable_dns_hostnames = true
  enable_dns_support   = true

  public_subnet_tags = {
    "kubernetes.io/role/elb" = "1"
  }

  private_subnet_tags = {
    "kubernetes.io/role/internal-elb" = "1"
  }

  tags = {
    Name = "eks-production-basics-vpc"
  }
}