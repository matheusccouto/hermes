resource "hostinger_vps_ssh_key" "hermes" {
  name = var.ssh_key_name
  key  = var.ssh_public_key

  lifecycle {
    prevent_destroy = true
  }
}

resource "hostinger_vps" "hermes" {
  plan           = var.vps_plan
  data_center_id = var.data_center_id
  template_id    = var.template_id
  ssh_key_ids    = [hostinger_vps_ssh_key.hermes.id]

  # Existing VPS adopted via Terraform import.
  # Keep prevent_destroy and ignore_changes so Terraform never rebuilds or wipes the VPS.
  lifecycle {
    prevent_destroy = true
    ignore_changes = [
      plan,
      data_center_id,
      template_id,
      post_install_script_id,
      ssh_key_ids,
    ]
  }
}

output "vps_id" {
  description = "Hostinger VPS ID"
  value       = hostinger_vps.hermes.id
}

output "vps_ipv4" {
  description = "Hostinger VPS IPv4 address"
  value       = hostinger_vps.hermes.ipv4_address
  sensitive   = true
}

output "vps_hostname" {
  description = "Hostinger VPS hostname"
  value       = hostinger_vps.hermes.hostname
  sensitive   = true
}
