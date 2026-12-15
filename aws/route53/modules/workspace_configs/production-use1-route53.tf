# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  production-use1-route53 = {
    acm = {
      certificates = {
        "jalgraves.com" = {
          label                     = "jalgraves-use1"
          ns1_hosted_domain         = true
          subject_alternative_names = ["*.jalgraves.com"]
        }
      }
    }
    dns = {
      default_ttl = "300"
      zones       = {}
    }
    environment = "production"
    region      = "us-east-1"
    region_code = "use1"
  }
}
