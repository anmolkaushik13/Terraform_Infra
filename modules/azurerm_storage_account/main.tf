resource "azurerm_storage_account" "stg" {
  name = var.stg_name
  location = var.location
  resource_group_name = var.rg
  account_tier = var.account_tier
  account_replication_type = var.account_replication_type
  tags                = var.tags
}