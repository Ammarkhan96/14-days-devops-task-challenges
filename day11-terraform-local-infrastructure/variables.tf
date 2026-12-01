variable "project_name" {
  description = "Name of the DevOps project"

  type    = string
  default = "day11-terraform"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "staging"
}