variable "resource_group_name" {
  type        = string
  description = "Name of new Resource Group"
  default     = "steve_fawcett"
}

variable "resource_group_location" {
  type        = string
  description = "Location of the resource group."
  default     = "West Europe"
}

variable "tags" {
  type        = map(string)
  description = "A mapping of tags to assign to the resources."
  default = {
    Owner       = "Steve Fawcett"
    Environment = "Development"
  }
}

variable "email" {
  type        = string
  description = "Owners Email"
  default     = "steve.fawcett@capgemini.com"
}

variable "owner" {
  type        = string
  description = "Owners Name"
  default     = "Steve Fawcett"
}

variable "project" {
  type        = string
  description = "Project Name"
  default     = "Learning"
}

variable "SubDomainName" {
  type        = string
  description = "AI Foundry Sub Domain Name"
}

variable "model_name" {
  type    = string
  default = "prebuilt-read"
}

variable "document_intelligence_api_version" {
  type    = string
  default = "2024-11-30"
}

