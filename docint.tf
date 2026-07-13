resource "azurerm_cognitive_account" "document_intelligence" {
  name                = "steve_fawcett_docint"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  kind     = "FormRecognizer"
  sku_name = "S0"

  custom_subdomain_name = var.SubDomainName

  tags = {
    Environment = "dev"
    Service     = "DocumentIntelligence"
    Owner       = "Steve Fawcett"
    Org         = "Cap Gemini"
    Reference   = "PCAG-493"
  }
}
