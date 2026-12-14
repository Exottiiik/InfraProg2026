output "public_dns" {
  description = "Public DNS name of the dev web instance."
  value       = module.application.public_dns
}
