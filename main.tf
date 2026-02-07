module "aws" {
  source              = "./aws"
  env                 = var.env
  aws_region          = var.aws_region
  ssh_public_key_path = var.ssh_public_key_path
}

module "gcp" {
  source              = "./gcp"
  env                 = var.env
  gcp_region          = var.gcp_region
  project_id          = var.gcp_project_id
  gcp_zone            = var.gcp_zone
  ssh_username        = var.ssh_username
  ssh_public_key_path = var.ssh_public_key_path
}