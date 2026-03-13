resource "azurerm_kubernetes_cluster" "kvcluster" {
  name = var.name
  location = var.location
  resource_group_name = var.resource_group_name
  dns_prefix = var.dns_prefix
tags                = var.tags
  default_node_pool {
    name = "default"
    node_count = var.node_count
    vm_size = var.vm_size
  }
  identity {
    type = "SystemAssigned"
  }
}