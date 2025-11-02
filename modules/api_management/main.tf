resource "azurerm_api_management" "main" {
  name                = "apim-${var.env}"
  location            = var.location
  resource_group_name = var.rg_name
  publisher_name      = "Cloud Team"
  publisher_email     = "cloudteam@example.com"
  sku_name            = "Developer_1"
  virtual_network_type = "Internal"

  virtual_network_configuration {
    subnet_id = var.subnet_id
  }
}
