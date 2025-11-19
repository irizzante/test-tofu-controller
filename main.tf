terraform {
  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

provider "github" {
  token = var.token
}

provider "random" {}

# Generate a random name for the repository
resource "random_pet" "repo_name" {
  length    = 2
  separator = "-"
}

# Create the GitHub repository
resource "github_repository" "example" {
  name        = random_pet.repo_name.id
  description = "Repository created by Terraform with random name"
  visibility  = var.visibility

  # Repository settings
  has_issues    = true
  has_wiki      = true
  has_projects  = true
  has_downloads = true

  # Merge strategies
  allow_merge_commit = true
  allow_squash_merge = true
  allow_rebase_merge = true

  # Initialize with README
  auto_init = true
}

# Output the repository details
output "repository_name" {
  description = "The name of the created repository"
  value       = github_repository.example.name
}

output "repository_url" {
  description = "The HTTPS URL to the repository"
  value       = github_repository.example.html_url
}

output "repository_https_clone_url" {
  description = "The HTTPS clone URL for the repository"
  value       = "${github_repository.example.html_url}.git"
}

output "repository_ssh_clone_url" {
  description = "The SSH clone URL for the repository"
  value       = github_repository.example.ssh_clone_url
}

output "repository_full_name" {
  description = "The full name of the repository (owner/name)"
  value       = github_repository.example.full_name
}
