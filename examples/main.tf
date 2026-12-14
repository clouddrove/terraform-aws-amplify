provider "aws" {
  region = "ca-central-1"
}

module "amplify" {
  source = "../"

  name        = "amplify"
  environment = "test"
  label_order = ["name", "environment"]

  amplify_enabled    = true
  platform           = "WEB"
  amplify_repository = "https://github.com/clouddrove/terraform-aws-amplify"
  access_token       = var.github_access_token

  # Build settings
  cache_config_type  = "AMPLIFY_MANAGED"
  build_compute_type = "STANDARD_8GB"
  build_spec         = <<-EOT
    version: 1
    frontend:
      phases:
        # IMPORTANT - Please verify your build commands
        build:
          commands: []
      artifacts:
        # IMPORTANT - Please verify your build output directory
        baseDirectory: /
        files:
          - '**/*'
      cache:
        paths: []
  EOT

  # Automatic branch creation for feature branches
  enable_auto_branch_creation   = true
  enable_branch_auto_build      = true
  enable_branch_auto_deletion   = true
  auto_branch_creation_patterns = ["feature/*"]
  auto_branch_creation_config = {
    enable_auto_build = true
    stage             = "DEVELOPMENT"
  }

  amplify_app_environment_variables = {
    ENV = "test"
  }

  custom_rules = [
    {
      source = "/<*>"
      status = "404-200"
      target = "/index.html"
    }
  ]

  # Optional backend environment, linked to the master branch below.
  backend_enable   = true
  environment_name = "staging"

  branches = {
    master = {
      framework                  = "React"
      stage                      = "PRODUCTION"
      enable_auto_build          = true
      attach_backend_environment = true
      enable_webhook             = true
      environment_variables = {
        REACT_APP_ENV = "production"
      }
    }
    develop = {
      stage                       = "DEVELOPMENT"
      enable_auto_build           = true
      enable_pull_request_preview = true
    }
  }

  # Uncomment to attach a custom domain (the domain must be in your account or verifiable via DNS).
  # domain_associations = {
  #   "example.com" = {
  #     sub_domains = [
  #       { branch_name = "master", prefix = "" },
  #       { branch_name = "master", prefix = "www" },
  #       { branch_name = "develop", prefix = "dev" },
  #     ]
  #   }
  # }
}
