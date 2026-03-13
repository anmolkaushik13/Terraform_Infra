locals {
  common_tags = {
    Managed_By   = "Terraform"
    Credit_Limit = "5$"
    Owner        = "ToAppTeam"
    Environment  = "dev"
  }
}

module "resource_group" {
  source   = "../../modules/azurerm_resource_group"
  rg       = "app_rg"
  location = "centralindia"
  tags     = local.common_tags
}

# module "storage_account" {
#   depends_on               = [module.resource_group]
#   source                   = "../../modules/azurerm_storage_account"
#   stg_name                 = "appstorage"
#   location                 = "centralindia"
#   rg                       = "app_rg"
#   account_replication_type = "LRS"
#   account_tier             = "Standard"
#   tags                     = local.common_tags
# }

module "publicip" {
  depends_on          = [module.resource_group]
  source              = "../../modules/azurerm_public_ip"
  pip                 = "appip"
  location            = "centralindia"
  resource_group_name = "app_rg"
  allocation_method   = "Dynamic"
  tags                = local.common_tags
}

module "acr" {
  depends_on = [module.resource_group]
  source     = "../../modules/azurerm_container_registry"
  name       = "appacr01"
  location   = "centralindia"
  rg         = "app_rg"
  sku        = "Premium"
  tags       = local.common_tags
}

module "keyvault" {
  depends_on          = [module.resource_group]
  source              = "../../modules/azurerm_key_vault"
  name                = "appkeyvault"
  location            = "centralindia"
  resource_group_name = "app_rg"
  sku_name            = "standard"
  tags                = local.common_tags
}

module "aks" {
  depends_on          = [module.resource_group]
  source              = "../../modules/azurerm_kubernets_services"
  name                = "appacr"
  location            = "centralindia"
  resource_group_name = "app_rg"
  dns_prefix          = "aks-dev-todoapp"
  tags                = local.common_tags
}

module "sql_server" {
  depends_on                   = [module.resource_group]
  source                       = "../../modules/azurerm_sql_server"
  name                         = "appsqlserver"
  location                     = "centralindia"
  resource_group_name          = "app_rg"
  administrator_login          = "applogin"
  administrator_login_password = "App@123"
  tags                         = local.common_tags
}

module "sql_database" {
  depends_on  = [module.sql_server]
  source      = "../../modules/azurerm_sql_database"
  name        = "appdatabase"
  server_id   = module.sql_server.server_id
  max_size_gb = "2"
  tags        = local.common_tags

}
