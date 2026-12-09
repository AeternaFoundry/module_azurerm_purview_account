resource "azurerm_purview_account" "purview_accounts" {
  for_each = var.purview_accounts

  location                    = each.value.location
  name                        = each.value.name
  resource_group_name         = each.value.resource_group_name
  managed_event_hub_enabled   = each.value.managed_event_hub_enabled
  managed_resource_group_name = each.value.managed_resource_group_name
  public_network_enabled      = each.value.public_network_enabled
  tags                        = each.value.tags

  identity {
    identity_ids = each.value.identity.identity_ids
    type         = each.value.identity.type
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

