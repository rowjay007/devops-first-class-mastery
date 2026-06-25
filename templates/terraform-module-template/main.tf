# Terraform module template
# Copy this directory and customize

terraform {
  required_version = ">= 1.5.0"
  required_providers {
    # Add your provider here
  }
}

variable "environment" {
  description = "Deployment environment (dev, staging, production)"
  type        = string
  validation {
    condition     = contains(["dev", "staging", "production"], var.environment)
    error_message = "Environment must be dev, staging, or production."
  }
}

variable "tags" {
  description = "Tags applied to all resources"
  type        = map(string)
  default = {
    project     = "devops-mastery"
    managed_by  = "terraform"
  }
}

# Add resources here

output "example" {
  description = "Example output"
  value       = "customize me"
}
