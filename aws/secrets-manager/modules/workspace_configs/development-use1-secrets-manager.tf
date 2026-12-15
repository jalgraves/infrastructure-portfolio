# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  development-use1-secrets-manager = {
    account_name = "development"
    environment  = "development"
    region       = "us-east-1"
    region-code  = "use1"
    github_repos = {
      infrastructure-portfolio = {
        secrets = {
          aws = {
            description    = "Terraform AWS configs. Created via Terraform workspace ${terraform.workspace}"
            enabled        = true
            default_values = {}
            tags           = {}
          }
        }
      }
    }
  }
}
