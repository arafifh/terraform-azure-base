resource "azurerm_private_endpoint" "sql" {
  name                = "pe-sql-${var.env}"
  location            = var.location
  resource_group_name = var.rg_name
  subnet_id           = var.subnet_id

  private_service_connection {
    name                           = "sqlConnection"
    private_connection_resource_id = var.sql_resource_id
    subresource_names              = ["sqlServer"]
    is_manual_connection           = false
  }
}

resource "azurerm_private_endpoint" "storage" {
  name                = "pe-storage-${var.env}"
  location            = var.location
  resource_group_name = var.rg_name
  subnet_id           = var.subnet_id

  private_service_connection {
    name                           = "storageConnection"
    private_connection_resource_id = var.storage_resource_id
    subresource_names              = ["blob"]
    is_manual_connection           = false
  }
}
