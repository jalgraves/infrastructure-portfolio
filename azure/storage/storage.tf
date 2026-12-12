# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

data "azurerm_client_config" "current" {}

resource "azurerm_resource_group" "this" {
  # Resource groups provide a logical container to manage and organize Azure resources,
  # simplifying administration and enabling efficient resource management.
  for_each = {
    for resource_group_name, resource_group in local.configs.resource_groups : resource_group_name => resource_group
  }
  name     = each.key
  location = each.value.location
  tags     = each.value.tags
  lifecycle {
    prevent_destroy = false
  }
}

resource "azurerm_storage_account" "this" {
  # A top-level cloud container that holds your Azure Storage data objects
  # and gives them a unique web address (accessible over HTTP or HTTPS).
  for_each = {
    for item in flatten([
      for resource_group_name, resource_group in local.configs.resource_groups : [
        for storage_account_name, storage_account in resource_group.storage_accounts : {
          resource_group_name             = resource_group_name
          storage_account_name            = storage_account_name
          account_tier                    = storage_account.account_tier
          account_replication_type        = storage_account.account_replication_type
          account_kind                    = storage_account.account_kind
          min_tls_version                 = storage_account.min_tls_version
          https_traffic_only_enabled      = storage_account.https_traffic_only_enabled
          allow_nested_items_to_be_public = storage_account.allow_nested_items_to_be_public
          tags                            = storage_account.tags
          blob_properties = {
            versioning_enabled = storage_account.blob_properties.versioning_enabled
            delete_retention_policy = {
              days = storage_account.blob_properties.delete_retention_policy.days
            }
            container_delete_retention_policy = {
              days = storage_account.blob_properties.container_delete_retention_policy.days
            }
          }
        }
      ]
    ])
    : "${item.resource_group_name}:${item.storage_account_name}" => item
  }
  name                            = each.value.storage_account_name
  resource_group_name             = azurerm_resource_group.this[each.value.resource_group_name].name
  location                        = azurerm_resource_group.this[each.value.resource_group_name].location
  account_tier                    = each.value.account_tier
  account_replication_type        = each.value.account_replication_type
  account_kind                    = each.value.account_kind
  min_tls_version                 = each.value.min_tls_version
  https_traffic_only_enabled      = each.value.https_traffic_only_enabled
  allow_nested_items_to_be_public = each.value.allow_nested_items_to_be_public

  # Versioning and recovery
  blob_properties {
    versioning_enabled = each.value.blob_properties.versioning_enabled

    delete_retention_policy {
      days = each.value.blob_properties.delete_retention_policy.days
    }

    container_delete_retention_policy {
      days = each.value.blob_properties.container_delete_retention_policy.days
    }
  }

  tags = each.value.tags

  lifecycle {
    prevent_destroy = false
  }
}

resource "azurerm_storage_container" "this" {
  for_each = {
    for item in flatten([
      for resource_group_name, resource_group in local.configs.resource_groups : [
        for container_name, container in resource_group.containers : {
          resource_group_name   = resource_group_name
          storage_account_name  = container.storage_account_name
          container_name        = container_name
          container_access_type = container.container_access_type
        }
      ]
    ])
    : "${item.resource_group_name}:${item.storage_account_name}" => item
  }
  name                  = each.value.container_name
  storage_account_id    = azurerm_storage_account.this["${each.value.resource_group_name}:${each.value.storage_account_name}"].id
  container_access_type = each.value.container_access_type

  lifecycle {
    prevent_destroy = false
  }
}

# Grant the current identity access to Terraform state
resource "azurerm_role_assignment" "this" {
  for_each = {
    for item in flatten([
      for resource_group_name, resource_group in local.configs.resource_groups : [
        for storage_account_name, storage_account in resource_group.storage_accounts : {
          resource_group_name  = resource_group_name
          storage_account_name = storage_account_name
          role_definition_name = storage_account.role_definition_name
        }
      ]
    ])
    : "${item.resource_group_name}:${item.storage_account_name}" => item
  }
  scope                = azurerm_storage_account.this["${each.value.resource_group_name}:${each.value.storage_account_name}"].id
  role_definition_name = each.value.role_definition_name
  principal_id         = data.azurerm_client_config.current.object_id
}
