# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

module "configs" {
  source    = "./modules/workspace_configs"
  workspace = terraform.workspace
}

data "aws_s3_bucket" "this" {
  for_each = {
    for site_name, site in local.configs.sites : site_name => site
  }
  bucket = each.value.bucket_name
}

data "aws_acm_certificate" "this" {
  for_each = {
    for site_name, site in local.configs.sites : site_name => site
  }
  domain = each.value.domain
}

locals {
  configs = module.configs.values
}
