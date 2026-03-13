data "azurerm_client_config" "config" {}


resource "azurerm_key_vault" "kv" {
  name                        = var.name
  location                    = var.location
  resource_group_name         = var.resource_group_name
  sku_name                    = var.sku_name
  enabled_for_disk_encryption = true
  tenant_id                   = data.azurerm_client_config.config.tenant_id
  soft_delete_retention_days  = 7
  purge_protection_enabled    = false
  tags                = var.tags

  access_policy {
    tenant_id = data.azurerm_client_config.config.tenant_id
    object_id = data.azurerm_client_config.config.object_id

    key_permissions = [
      "Get"
    ]
    secret_permissions = [
      "Get"
    ]
    storage_permissions = [
      "Get"
    ]
  }
}
