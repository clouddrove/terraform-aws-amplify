output "id" {
  value       = module.amplify.id
  description = "Amplify App ID."
}

output "name" {
  value       = module.amplify.name
  description = "Amplify App name."
}

output "arn" {
  value       = module.amplify.arn
  description = "Amplify App ARN."
}

output "default_domain" {
  value       = module.amplify.default_domain
  description = "Amplify App domain (non-custom)."
}

output "branches" {
  value       = module.amplify.branches
  description = "Created Amplify branches."
}

output "backend_environment_arn" {
  value       = module.amplify.backend_environment_arn
  description = "ARN of the Amplify backend environment."
}
