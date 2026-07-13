resource "azurerm_resource_group" "rg" {
  location = var.resource_group_location
  name     = var.resource_group_name

  tags = local.tags
}

output "id" {
  value = azurerm_resource_group.rg.id
}
