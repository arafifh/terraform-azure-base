resource "azurerm_mssql_server" "sql" {
  name                         = "sql-${var.env}"
  resource_group_name           = var.rg_name
  location                      = var.location
  version                       = "12.0"
  administrator_login           = "sqladmin"
  administrator_login_password  = var.sql_admin_password
}

resource "azurerm_mssql_database" "db" {
  name                = "sqldb-${var.env}"
  server_id           = azurerm_mssql_server.sql.id
  sku_name            = "S0"
}

output "sql_resource_id" {
  value = azurerm_mssql_server.sql.id
}
