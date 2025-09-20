output "ssh_private_key_pem" {
  description = "Private SSH key"
  value       = tls_private_key.ssh_key.private_key_pem
  sensitive   = true
}

output "vps_ip" {
  description = "VPS IP address"
  value       = data.ovh_vps.vps.ips
}
