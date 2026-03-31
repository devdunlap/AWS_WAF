# Root main.tf - Orchestrates all modules
terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
    archive = {
      source  = "hashicorp/archive"
      version = "~> 2.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Data sources
data "aws_availability_zones" "available" {
  state = "available"
}

# Networking Module
module "networking" {
  source = "./modules/networking"

  project_name             = var.project_name
  environment              = var.environment
  vpc_cidr                 = var.vpc_cidr
  availability_zones       = data.aws_availability_zones.available.names
}

# IAM Module
module "iam" {
  source = "./modules/iam"

  project_name = var.project_name
  environment  = var.environment
}

# Security Module
module "security" {
  source = "./modules/security"

  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.networking.vpc_id
  vpc_cidr     = var.vpc_cidr
}

# Storage Module
module "storage" {
  source = "./modules/storage"

  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.networking.vpc_id
  database_subnet_ids = module.networking.database_subnet_ids
  database_security_group_id = module.security.database_security_group_id
  rds_monitoring_role_arn = module.iam.rds_monitoring_role_arn
}

# Compute Module
module "compute" {
  source = "./modules/compute"

  project_name               = var.project_name
  environment                = var.environment
  vpc_id                     = module.networking.vpc_id
  public_subnet_ids          = module.networking.public_subnet_ids
  private_subnet_ids         = module.networking.private_subnet_ids
  web_security_group_id      = module.security.web_security_group_id
  app_security_group_id      = module.security.app_security_group_id
  lambda_execution_role_arn  = module.iam.lambda_execution_role_arn
  domain_name                = var.domain_name
}

# CDN Module
module "cdn" {
  source = "./modules/cdn"

  project_name               = var.project_name
  environment                = var.environment
  domain_name                = var.domain_name
  s3_bucket_domain_name      = module.storage.s3_bucket_domain_name
  s3_bucket_id               = module.storage.s3_bucket_id
  alb_dns_name               = module.compute.alb_dns_name
  alb_name                   = module.compute.alb_name
  api_gateway_domain_name    = module.compute.api_gateway_domain_name
  api_gateway_execution_arn  = module.compute.api_gateway_execution_arn
  waf_web_acl_arn            = module.security.waf_web_acl_arn
  acm_certificate_arn        = module.compute.acm_certificate_arn
}

# Monitoring Module
module "monitoring" {
  source = "./modules/monitoring"

  project_name           = var.project_name
  environment            = var.environment
  autoscaling_group_name = module.compute.autoscaling_group_name
  waf_web_acl_arn        = module.security.waf_web_acl_arn
  lambda_function_name   = module.compute.lambda_function_name
}
