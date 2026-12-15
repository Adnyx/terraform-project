locals {
  # Préfixe de nommage imposé : <projet>-<env>, par exemple "heh-dev"
  naming_prefix = "${var.project}-${var.env}"

  common_tags = {
    Project     = var.project
    Environment = var.env
  }
}

module "vpc" {
  # checkov:skip=CKV_TF_1: module du registry Terraform officiel, épinglé par contrainte de version ; un hash de commit n'est possible qu'avec une source git
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 6.0"

  name = local.naming_prefix
  cidr = var.vpc_cidr

  # 2 zones de disponibilité : us-east-1a et us-east-1b
  azs = ["${var.region}a", "${var.region}b"]

  # Sous-réseaux /24 calculés à partir du CIDR du VPC (/16 + 8 bits = /24).
  # En dev (10.10.0.0/16) : publics 10.10.101.0/24 et 10.10.102.0/24,
  # privés 10.10.1.0/24 et 10.10.2.0/24. Même code pour staging et prod.
  public_subnets  = [cidrsubnet(var.vpc_cidr, 8, 101), cidrsubnet(var.vpc_cidr, 8, 102)]
  private_subnets = [cidrsubnet(var.vpc_cidr, 8, 1), cidrsubnet(var.vpc_cidr, 8, 2)]

  # Exigé par la consigne : noms d'hôtes DNS activés
  enable_dns_hostnames = true
  # Les instances des sous-réseaux publics reçoivent une IP publique
  map_public_ip_on_launch = true

  # NAT : une seule partagée si single_nat_gateway = true (dev, staging),
  # sinon une par zone (prod)
  enable_nat_gateway     = true
  single_nat_gateway     = var.single_nat_gateway
  one_nat_gateway_per_az = !var.single_nat_gateway

  tags = local.common_tags
}
