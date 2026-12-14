output "public_dns" {
  description = "Public DNS name of the web instance."
  value       = aws_instance.web.public_dns
}
