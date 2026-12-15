# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

module "s3" {
  source = "git::https://github.com/JalGravesInc/terraform-aws-s3-bucket?ref=7cb7cb949788fe3c6e80676b7b97d1b00cae9fd0"

  for_each = {
    for bucket_name, bucket in local.configs.buckets : bucket_name => bucket
  }

  bucket_name         = each.key
  bucket_policy       = each.value.policy
  cors_rules          = try(each.value.cors_rules, [])
  object_ownership    = each.value.object_ownership
  public_access_block = try(each.value.public_access_block, local.default_public_access_block)
  versioning          = each.value.versioning
}
