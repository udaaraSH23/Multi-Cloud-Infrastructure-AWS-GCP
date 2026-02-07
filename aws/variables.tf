variable "env" {
  type = string
}

variable "aws_region" {
  type = string
}

variable "ssh_public_key_path" {
  description = "Path to the public SSH key"
  type        = string
}
