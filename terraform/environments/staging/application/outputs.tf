output "public_dns" {
  description = "Public DNS name of the staging web instance."
  value       = module.application.public_dns
}
