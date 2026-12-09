data "azurerm_container_registry_token" "container_registry_token_lookup" {
  for_each = var.container_registry_token_lookup

  container_registry_name = each.value.container_registry_name
  name                    = each.value.name
  resource_group_name     = each.value.resource_group_name

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      read = timeouts.value.read
    }
  }
}

