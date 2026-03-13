resource "azurerm_public_ip" "publicip" {
  name = var.pip
  location = var.location
  resource_group_name = var.resource_group_name
  allocation_method = var.allocation_method
  tags                = var.tags
}