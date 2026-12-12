# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

locals {
  production-east-us-storage = {
    resource_groups = {
      production-east-us-storage = {
        location = "East US"
        tags = {
          environment        = "production"
          provisioner        = "terraform"
          terraformWorkspace = terraform.workspace
        }
        storage_accounts = {
          jalgraves = {
            account_tier                    = "Standard"
            account_replication_type        = "LRS"
            account_kind                    = "StorageV2"
            min_tls_version                 = "TLS1_2"
            https_traffic_only_enabled      = true
            allow_nested_items_to_be_public = false
            role_definition_name            = "Storage Blob Data Contributor"
            blob_properties = {
              versioning_enabled = true
              delete_retention_policy = {
                days = 30
              }
              container_delete_retention_policy = {
                days = 30
              }
            }
            tags = {
              environment        = "production"
              provisioner        = "terraform"
              terraformWorkspace = terraform.workspace
            }
          }
        }
        containers = {
          tfstate = {
            container_access_type = "private"
            storage_account_name  = "jalgraves"
          }
        }
      }
    }
  }
}
