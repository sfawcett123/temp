output "servicebus_namespace" {
  value = azurerm_servicebus_namespace.sb.name
}

output "queue_name" {
  value = azurerm_servicebus_queue.queue.name
}

output "principle" {
  value = azurerm_api_management.example.identity[0]
}

output "apim_gateway_url" {
  value = azurerm_api_management.example.gateway_url
}

output "api_path" {
  value = azurerm_api_management_api.example.path
}

output "api_url" {
  value = "${azurerm_api_management.example.gateway_url}/${azurerm_api_management_api.example.path}"
}

output "primary_key" {
  value     = azurerm_cognitive_account.document_intelligence.primary_access_key
  sensitive = true
}

output "endpoint" {
  value = azurerm_cognitive_account.document_intelligence.endpoint
}

output "policy_xml_content" {
  value = local.xml_content
}

output "resource_group" {
  value = azurerm_resource_group.rg.name
}

output "api_id" {
  value = azurerm_api_management.example.id
}

output "servicebus_connection_string" {
  value     = azurerm_servicebus_namespace_authorization_rule.example.primary_connection_string
  sensitive = true
}
