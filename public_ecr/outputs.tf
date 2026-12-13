output "repository_uri" {
  description = "The URL of the public ECR repository."
  value       = aws_ecrpublic_repository.public_ecr.repository_uri
}

output "repository_arn" {
  description = "The ARN of the public ECR repository."
  value       = aws_ecrpublic_repository.public_ecr.arn
}

output "repository_name" {
  description = "The name of the public ECR repository."
  value       = aws_ecrpublic_repository.public_ecr.repository_name
}

output "repository_registry_id" {
  description = "The registry ID of the public ECR repository."
  value       = aws_ecrpublic_repository.public_ecr.registry_id
}