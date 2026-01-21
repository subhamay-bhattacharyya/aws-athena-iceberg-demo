# --- root/aws/tf/root/variables.tf ---

variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}
variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "devl"

  validation {
    condition     = contains(["devl", "test", "prod"], var.environment)
    error_message = "Environment must be devl, test, or prod."
  }
}
variable "project_name" {
  description = "Project name for resource naming"
  type        = string
  default     = "proj"
}

######################################## Tags ######################################################
variable "tags" {
  description = "A map of tags to assign to resources"
  type        = map(string)
  default = {
    Project = "AWS Athena Iceberg"
    Owner   = "Subhamay Bhattacharyya"
    Env     = "Dev"
  }
}