variable "name_prefix" { type = string }
variable "location" { type = string }
variable "resource_group_name" { type = string }
variable "subnet_id" { type = string }
variable "network_security_group_id" { type = string }
variable "admin_username" { type = string }
variable "admin_ssh_public_key" { type = string }
variable "vm_size" { type = string }
variable "count" { type = number }
variable "default_tags" { type = map(string) }

resource "azurerm_network_interface" "this" {
  count               = var.count
  name                = format("%s-nic-%02d", var.name_prefix, count.index + 1)
  location            = var.location
  resource_group_name = var.resource_group_name
  network_security_group_id = var.network_security_group_id

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
  }

  tags = var.default_tags
}

resource "azurerm_linux_virtual_machine" "this" {
  count               = var.count
  name                = format("%s-vm-%02d", var.name_prefix, count.index + 1)
  location            = var.location
  resource_group_name = var.resource_group_name
  size                = var.vm_size
  admin_username      = var.admin_username

  network_interface_ids = [azurerm_network_interface.this[count.index].id]

  admin_ssh_key {
    username   = var.admin_username
    public_key = var.admin_ssh_public_key
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

  tags = var.default_tags
  depends_on = [azurerm_network_interface.this]
}

output "vm_ids" {
  value = azurerm_linux_virtual_machine.this.*.id
}
