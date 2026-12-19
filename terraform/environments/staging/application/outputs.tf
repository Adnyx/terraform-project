output "instance_public_dns" {
  description = "Nom DNS public de l'instance EC2"
  value       = module.application.public_dns
}

output "url" {
  description = "URL de la page Nginx"
  value       = "http://${module.application.public_dns}"
}
