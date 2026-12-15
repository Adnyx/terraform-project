variable "project" {
  description = "Nom du projet (préfixe des ressources)"
  type        = string
}

variable "env" {
  description = "Nom de l'environnement (dev, staging ou prod)"
  type        = string
}

variable "instance_type" {
  description = "Type d'instance EC2"
  type        = string
}

variable "vpc_id" {
  description = "ID du VPC dans lequel créer le security group"
  type        = string
}

variable "subnet_id" {
  description = "ID du sous-réseau public où placer l'instance"
  type        = string
}

variable "instance_profile" {
  description = "Profil d'instance IAM attaché à l'EC2 (AWS Academy fournit LabInstanceProfile)"
  type        = string
  default     = "LabInstanceProfile"
}
