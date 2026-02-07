module "aws" {
  source      = "./aws"
  env         = var.env
  aws_region  = var.aws_region
}

module "gcp" {
  source              = "./gcp"
  env                 = var.env
  gcp_region          = var.gcp_region
  project_id      = var.gcp_project_id
}