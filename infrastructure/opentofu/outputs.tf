output "public_ip_address" {
  value = azurerm_public_ip.main.ip_address
}

output "vm_hostname" {
  value = "${var.domain_name_prefix}.${azurerm_public_ip.main.fqdn}"
}

output "ssh_command" {
  value = "ssh ${var.admin_username}@${azurerm_public_ip.main.ip_address}"
}