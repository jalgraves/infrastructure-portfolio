# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

variable "workspace" {
  type        = string
  description = <<EOT
    The Terraform workspace that is selected before Terraform runs.
    It is used to determine which values to use when creating the resources in the root `storage/` directory.
  EOT
}

locals {
  workspaces = {
    production-east-us-storage = local.production-east-us-storage
  }
}

output "values" {
  description = "These are the inputs that will be used to create the resources in the root `storage/` directory."
  value       = local.workspaces[var.workspace]
}
