resource "azurerm_mssql_server" "sql_server" {
  name = var.name
  location = var.location
  resource_group_name = var.resource_group_name
  version = "12.0"
  administrator_login = var.administrator_login
  administrator_login_password = var.administrator_login_password
  minimum_tls_version = "1.2"
tags                = var.tags
}