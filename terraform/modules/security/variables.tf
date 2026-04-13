variable "name_prefix" { type = string }
variable "location" { type = string }
variable "resource_group_name" { type = string }
variable "default_tags" { type = map(string) }
variable "ssh_cidr" { type = string }
variable "monitoring_cidr" { type = string }
