resource "azurerm_container_registry" "acr" {
  name = var.name
  resource_group_name = var.rg
  location = var.location
  sku = var.sku
  admin_enabled = false
  tags                = var.tags
}