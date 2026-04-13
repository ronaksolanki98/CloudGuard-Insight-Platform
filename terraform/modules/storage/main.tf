variable "name_prefix" { type = string }
variable "location" { type = string }
variable "resource_group_name" { type = string }
variable "default_tags" { type = map(string) }

resource "azurerm_storage_account" "this" {
  name                     = lower(format("%sstore", var.name_prefix))
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  is_hns_enabled           = false
  min_tls_version          = "TLS1_2"
  allow_nested_items_to_be_public = false
  network_rules {
    default_action             = "Deny"
    bypass                     = ["AzureServices"]
  }
  tags = var.default_tags
}

output "storage_account_name" {
  value = azurerm_storage_account.this.name
}
