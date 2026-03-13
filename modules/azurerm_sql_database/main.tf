resource "azurerm_mssql_database" "database" {
  name = var.name
  server_id = var.server_id
  collation = "SQL_Latin1_General_CP1_CI_AS"
  license_type = "LicenseIncluded"
  max_size_gb = var.max_size_gb
  sku_name = "S0"
tags                = var.tags
}