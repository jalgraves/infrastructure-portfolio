# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  development-use1-route53 = {
    acm = {}
    dns = {
      default_ttl = "300"
      zones       = {}
    }
    environment = "development"
    region      = "us-east-1"
    region_code = "use1"
  }
}
