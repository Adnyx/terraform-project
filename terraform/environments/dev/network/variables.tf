variable "project" {
  description = "Nom du projet, utilisé comme préfixe des ressources"
  type        = string
}

variable "env" {
  description = "Nom de l'environnement (dev, staging ou prod)"
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.env)
    error_message = "env doit valoir dev, staging ou prod."
  }
}

variable "region" {
  description = "Région AWS utilisée pour le projet"
  type        = string
}

variable "vpc_cidr" {
  description = "Plage CIDR du VPC (un /16)"
  type        = string
}

variable "single_nat_gateway" {
  description = "true = une seule NAT Gateway partagée, false = une NAT Gateway par zone"
  type        = bool
}
