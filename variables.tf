variable "token" {
  description = "GitHub personal access token (PAT) for authentication"
  type        = string
  sensitive   = true
  # Can be set via environment variable GITHUB_TOKEN or -var flag
}

variable "visibility" {
  description = "The visibility of the repository (public or private)"
  type        = string
  default     = "public"
  
  validation {
    condition     = contains(["public", "private"], var.visibility)
    error_message = "Visibility must be either 'public' or 'private'."
  }
}
