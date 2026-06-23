output "arn" {
  value       = aws_ram_resource_share.this.arn
  description = "ARN of the AWS RAM Resource Share"
}

output "id" {
  value       = aws_ram_resource_share.this.id
  description = "ID of the AWS RAM Resource Share"
}

output "name" {
  value       = aws_ram_resource_share.this.name
  description = "Name of the AWS RAM Resource Share"
}
