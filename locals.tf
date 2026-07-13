locals {
  tags = merge(var.tags, { Email = var.email, Owner = var.owner, Project = var.project })

  xml_content = templatefile("${path.module}/policies/rate-limit.xml.tftpl", {
    queue_name  = azurerm_servicebus_queue.queue.name
    namespace   = "${azurerm_servicebus_namespace.sb.name}.servicebus.windows.net"
    endpoint    = azurerm_cognitive_account.document_intelligence.endpoint
    model_name  = var.model_name
    api_version = var.document_intelligence_api_version
    }
  )
}
