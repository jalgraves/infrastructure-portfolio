

output "buckets" {
  value = {
    for bucket_name, bucket in local.configs.buckets : bucket_name => module.s3[bucket_name].bucket
  }
}

# output "roles" {
#   description = "The IAM roles that match the production pattern."
#   value       = module.configs.roles
# }

# output "account" {
#   description = "The IAM roles that match the production pattern."
#   value       = module.configs.account_alias
# }
