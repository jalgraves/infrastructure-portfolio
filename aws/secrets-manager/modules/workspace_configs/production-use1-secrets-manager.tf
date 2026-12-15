# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  production-use1-secrets-manager = {
    account_name = "production"
    environment  = "production"
    region       = "us-east-1"
    region-code  = "use1"
    github_repos = {
      infrastructure-portfolio = {
        secrets = {
          ns1 = {
            description    = "Terraform AWS configs. Created via Terraform workspace ${terraform.workspace}"
            enabled        = true
            default_values = {}
            tags = {
              repo = "infrastructure-portfolio"
            }
            policy = {
              Version = "2012-10-17"
              Statement = [{
                Effect = "Allow"
                Principal = {
                  AWS = "arn:aws:iam::433464105905:role/aws-reserved/sso.amazonaws.com/AWSReservedSSO_production-devops_72f53d53330d2686"
                }
                Action   = ["secretsmanager:*"]
                Resource = "*"
              }]
            }
          }
        }
      }
    }
  }
}
