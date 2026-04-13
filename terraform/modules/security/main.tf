variable "name_prefix" { type = string }
variable "location" { type = string }
variable "resource_group_name" { type = string }
variable "default_tags" { type = map(string) }
variable "ssh_cidr" { type = string }
variable "monitoring_cidr" { type = string }

resource "azurerm_network_security_group" "this" {
  name                = format("%s-nsg", var.name_prefix)
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.default_tags
}

resource "azurerm_network_security_rule" "ssh" {
  name                        = "Allow-SSH"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = var.ssh_cidr
  destination_address_prefix  = "*"
  network_security_group_name = azurerm_network_security_group.this.name
  resource_group_name         = var.resource_group_name
}

resource "azurerm_network_security_rule" "monitoring" {
  name                        = "Allow-Prometheus"
  priority                    = 110
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "9100"
  source_address_prefix       = var.monitoring_cidr
  destination_address_prefix  = "*"
  network_security_group_name = azurerm_network_security_group.this.name
  resource_group_name         = var.resource_group_name
}

output "nsg_id" {
  value = azurerm_network_security_group.this.id
}
