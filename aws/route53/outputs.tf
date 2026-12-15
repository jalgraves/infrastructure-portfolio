# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

output "acm" {
  # Certificate output is exported for other Terraform workspaces to consume.
  value = {
    certificates = {
      for cert in module.acm : cert.certificate.name => {
        arn = cert.certificate.arn
      }
    }
  }
}
