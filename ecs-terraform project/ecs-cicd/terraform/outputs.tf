output "app_url" {
  description = "Production URL (blue/green prod listener)"
  value       = "http://${aws_lb.app.dns_name}"
}

output "test_url" {
  description = "Test listener URL (new version during deployment)"
  value       = "http://${aws_lb.app.dns_name}:8081"
}

output "ecr_repository_url" {
  value = aws_ecr_repository.app.repository_url
}

output "github_connection_arn" {
  description = "Approve this connection in the console: Developer Tools > Settings > Connections"
  value       = aws_codestarconnections_connection.github.arn
}

output "pipeline_name" {
  value = aws_codepipeline.app.name
}
