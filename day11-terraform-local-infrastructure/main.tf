terraform {
  required_version = ">=1.5.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

resource "local_file" "devops_note" {
  filename = "${path.module}/output/${var.project_name}.txt"

  content = <<-EOT
    Project: ${var.project_name}
    Environment: ${var.environment}
    Managed by Terraform.
  EOT

  file_permission = "0644"
}