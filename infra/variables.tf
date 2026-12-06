variable "hostinger_api_token" {
  description = "Hostinger API token"
  type        = string
  sensitive   = true
}

variable "ssh_public_key" {
  description = "SSH public key for VPS access"
  type        = string
}

variable "ssh_key_name" {
  description = "Name of the SSH key in Hostinger"
  type        = string
  default     = "hermes"
}

variable "vps_plan" {
  description = "Hostinger VPS plan identifier"
  type        = string
  default     = "hostingercombr-vps-kvm1-brl-1m"
}

variable "data_center_id" {
  description = "Hostinger data center ID (22 = Campinas, Brazil)"
  type        = number
  default     = 22
}

variable "template_id" {
  description = "Hostinger VPS template ID (1121 = Ubuntu 24.04 with Docker)"
  type        = number
  default     = 1121
}
