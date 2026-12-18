variable "github_access_token" {
  type        = string
  default     = null
  sensitive   = true
  description = "GitHub personal access token used by Amplify to connect to the repository (set via TF_VAR_github_access_token)."
}
