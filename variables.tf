variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "ap-south-1" # Mumbai free tier
}

variable "bucket_name" {
  description = "Name for the S3 bucket — must be globally unique"
  type        = string
  # No default here — Terraform will force you to supply a value
}

variable "environment" {
  description = "Deployment environment tag"
  type        = string
  default     = "dev"
  # Validation block: Terraform rejects invalid values before touching AWS
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment must be dev, staging, or prod."
  }
}
