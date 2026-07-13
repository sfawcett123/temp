resource "azurerm_api_management" "example" {
  name                = "steve-fawcett-apim"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  publisher_name      = var.owner
  publisher_email     = var.email

  sku_name = "Developer_1"

  identity {
    type = "SystemAssigned"
  }

  tags = local.tags
}

#  Product (no subscription required)
resource "azurerm_api_management_product" "open" {
  product_id          = "open-product"
  api_management_name = azurerm_api_management.example.name
  resource_group_name = azurerm_resource_group.rg.name

  display_name          = "Open Product"
  subscription_required = false
  approval_required     = false
  published             = true
}

#  API
resource "azurerm_api_management_api" "example" {
  name                = "example-api"
  resource_group_name = azurerm_resource_group.rg.name
  api_management_name = azurerm_api_management.example.name
  revision            = "1"
  display_name        = "Example API"
  path                = "example"
  protocols           = ["https"]

  subscription_required = false

  service_url = azurerm_cognitive_account.document_intelligence.endpoint

}

resource "azurerm_api_management_api_operation" "analyze" {
  operation_id        = "analyze"
  api_name            = azurerm_api_management_api.example.name
  resource_group_name = azurerm_resource_group.rg.name
  display_name        = "Example API"
  api_management_name = azurerm_api_management.example.name

  method       = "POST"
  url_template = "/"
}

# Link API to Product
resource "azurerm_api_management_product_api" "link" {
  api_name            = azurerm_api_management_api.example.name
  product_id          = azurerm_api_management_product.open.product_id
  api_management_name = azurerm_api_management.example.name
  resource_group_name = azurerm_resource_group.rg.name

  depends_on = [
    azurerm_api_management_api.example,
    azurerm_api_management_product.open
  ]
}

# Policy

resource "azurerm_api_management_product_policy" "rate_limit" {
  product_id          = azurerm_api_management_product.open.product_id
  api_management_name = azurerm_api_management.example.name
  resource_group_name = azurerm_resource_group.rg.name

  xml_content = local.xml_content
}

### Basically this needs doing manually

#resource "azurerm_role_assignment" "apim_sender" {
#  scope                = azurerm_servicebus_namespace.sb.id
#  role_definition_name = "Azure Service Bus Data Sender"
#
#  principal_id = azurerm_api_management.example.identity[0].principal_id
#
#  depends_on = [ azurerm_api_management.example ]
#}

resource "azurerm_api_management_named_value" "docintel_key" {
  name                = "document-intelligence-key"
  api_management_name = azurerm_api_management.example.name
  resource_group_name = azurerm_resource_group.rg.name

  display_name = "Document-Intelligence-Key"
  secret       = true

  value = azurerm_cognitive_account.document_intelligence.primary_access_key
}

