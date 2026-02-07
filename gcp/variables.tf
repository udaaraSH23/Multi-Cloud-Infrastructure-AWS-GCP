variable "env" {
  type = string
}

variable "gcp_region" {
  type = string
}

variable "project_id" {
  type = string
}

variable "gcp_zone" {
  description = "The GCP zone to deploy the VM."
  type        = string
}

variable "ssh_username" {
  description = "The username to associate with the SSH key on the VMs."
  type        = string
}

variable "ssh_public_key_path" {
  description = "Path to the public SSH key"
  type        = string
}