# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

output "azurerm_client_config" {
  value = data.azurerm_client_config.current
}

output "resource_groups" {
  value = {
    for resource_group_name, resource_group in local.configs.resource_groups : resource_group_name => azurerm_resource_group.this[resource_group_name]
  }
}

output "containers" {
  value = {
    for resource_group_name, resource_group in local.configs.resource_groups : resource_group_name => {
      for container_name, container in resource_group.containers : container_name => azurerm_storage_container.this["${resource_group_name}:${container.storage_account_name}"]
    }
  }
}
