# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  production-use1-s3 = {
    account_name = "production"
    environment  = "production"
    region       = "us-east-1"
    region_code  = "use1"
    buckets = {
      production-use1-terraform-remote-state-vf5ecitv = {
        encryption       = { enabled = true }
        lifecycle_rules  = []
        object_ownership = "BucketOwnerEnforced"
        versioning = {
          enabled = true
          status  = "Enabled"
        }
        policy = {
          statements = [
            {
              sid     = "TerraformRemoteState"
              effect  = "Allow"
              actions = ["s3:*"]
              principals = [{
                type = "AWS"
                identifiers = [
                  "arn:aws:iam::433464105905:root",
                  "arn:aws:sts::433464105905:assumed-role/AWSReservedSSO_production-devops_72f53d53330d2686/test-user@jalgraves.com"
                ]
              }]
              resources = [
                "arn:aws:s3:::production-use1-terraform-remote-state-vf5ecitv/*",
                "arn:aws:s3:::production-use1-terraform-remote-state-vf5ecitv"
              ]
            }
          ]
        }
      }
      jalgraves-use1-static-site-qufitpog = {
        encryption       = { enabled = true }
        lifecycle_rules  = []
        object_ownership = "BucketOwnerEnforced"
        versioning = {
          enabled = true
          status  = "Enabled"
        }
        policy = {
          statements = [
            {
              sid     = "AllowCloudFrontServicePrincipal"
              effect  = "Allow"
              actions = ["s3:GetObject"]
              principals = [{
                type = "Service"
                identifiers = [
                  "cloudfront.amazonaws.com"
                ]
              }]
              resources = [
                "arn:aws:s3:::jalgraves-use1-static-site-qufitpog/*",
              ]
              conditions = [
                {
                  test     = "StringEquals"
                  variable = "AWS:SourceArn"
                  values   = ["arn:aws:cloudfront::433464105905:distribution/EXCALQG3214NF"]
                }
              ]
            }
          ]
        }
      }
    }
  }
}
