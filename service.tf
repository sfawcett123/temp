resource "azurerm_servicebus_namespace" "sb" {
  name                = "sb-demo-unique12345"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  sku = "Standard"
}

resource "azurerm_servicebus_queue" "queue" {
  name         = "orders"
  namespace_id = azurerm_servicebus_namespace.sb.id

  max_delivery_count = 10
}

resource "azurerm_servicebus_namespace_authorization_rule" "example" {
  namespace_id = azurerm_servicebus_namespace.sb.id
  name         = "orders"

  listen = true
  send   = true
  manage = true
}

