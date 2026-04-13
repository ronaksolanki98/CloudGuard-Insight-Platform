variable "name_prefix" { type = string }
variable "location" { type = string }
variable "address_space" { type = list(string) }
variable "subnets" {
  type = list(object({
    name           = string
    prefix         = string
    service_endpts = optional(list(string), [])
  }))
}

resource "azurerm_virtual_network" "this" {
  name                = format("%s-vnet", var.name_prefix)
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.address_space
  tags                = var.default_tags
}

resource "azurerm_subnet" "this" {
  for_each             = { for s in var.subnets : s.name => s }
  name                 = format("%s-%s", var.name_prefix, each.value.name)
  resource_group_name  = azurerm_virtual_network.this.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [each.value.prefix]
  service_endpoints    = each.value.service_endpts
  enforce_private_link_service_network_policies = false
}

output "vnet_id" {
  value = azurerm_virtual_network.this.id
}

output "subnet_ids" {
  value = { for name, subnet in azurerm_subnet.this : name => subnet.id }
}
