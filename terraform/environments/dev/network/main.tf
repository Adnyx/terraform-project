locals {
  naming_prefix = "${var.project}-${var.env}" # "heh-dev"
  common_tags = {
    Project     = var.project
    Environment = var.env
  }
}

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 6.0"

  name = local.naming_prefix
  cidr = var.vpc_cidr

  azs = ["${var.region}a", "${var.region}b"]

  public_subnets  = [cidrsubnet(var.vpc_cidr, 8, 101), cidrsubnet(var.vpc_cidr, 8, 102)]
  private_subnets = [cidrsubnet(var.vpc_cidr, 8, 1), cidrsubnet(var.vpc_cidr, 8, 2)]

  enable_dns_hostnames    = true
  map_public_ip_on_launch = true

  enable_nat_gateway     = true
  single_nat_gateway     = var.single_nat_gateway
  one_nat_gateway_per_az = !var.single_nat_gateway

  tags = local.common_tags
}
