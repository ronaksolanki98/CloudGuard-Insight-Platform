variable "name_prefix" { type = string }
variable "location" { type = string }
variable "resource_group_name" { type = string }
variable "default_tags" { type = map(string) }

resource "azurerm_log_analytics_workspace" "this" {
  name                = format("%s-law", var.name_prefix)
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "PerGB2018"
  retention_in_days   = 30
  tags                = var.default_tags
}

resource "azurerm_monitor_action_group" "pager" {
  name                = format("%s-mon-action", var.name_prefix)
  resource_group_name = var.resource_group_name
  short_name          = "actgrp"
  email_receiver {
    name                  = "alerts"
    email_address         = "monitoring@example.com"
    use_common_alert_schema = true
  }
  webhook_receiver {
    name        = "prometheus-alert"
    service_uri = var.alert_webhook_url
  }
  tags = var.default_tags
}

output "workspace_id" {
  value = azurerm_log_analytics_workspace.this.id
}

output "action_group_id" {
  value = azurerm_monitor_action_group.pager.id
}
