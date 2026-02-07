variable "aws_region" {
  description = "The AWS region to deploy resources."
  type        = string
  default     = "us-east-1"
}

variable "gcp_project_id" {
  description = "The ID of the GCP project."
  type        = string
}

variable "gcp_region" {
  description = "The GCP region to deploy resources."
  type        = string
  default     = "us-central1"
}

variable "gcp_zone" {
  description = "The GCP zone to deploy the VM."
  type        = string
  default     = "us-central1-a"
}

variable "gcp_credentials_file" {
  description = "Path to the GCP Service Account JSON key file."
  type        = string
  default     = "./gcp-key.json"
}

variable "ssh_public_key_path" {
  description = "Path to your local public SSH key file (e.g., ~/.ssh/id_rsa.pub)."
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}

variable "ssh_username" {
  description = "The username to associate with the SSH key on the VMs (e.g., ubuntu or your GCP OS Login username)."
  type        = string
  default     = "ubuntu" 
}

variable "env" {
  description = "The environment (e.g., dev, prod) for resource naming."
  type        = string
  default     = "dev"
}