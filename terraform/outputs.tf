# Root Outputs
output "cloudfront_distribution_id" {
  description = "CloudFront Distribution ID"
  value       = module.cdn.cloudfront_distribution_id
}

output "cloudfront_domain_name" {
  description = "CloudFront Distribution Domain Name"
  value       = module.cdn.cloudfront_domain_name
}

output "load_balancer_dns_name" {
  description = "Load Balancer DNS Name"
  value       = module.compute.alb_dns_name
}

output "api_gateway_url" {
  description = "API Gateway URL"
  value       = module.compute.api_gateway_url
}

output "waf_web_acl_arn" {
  description = "WAF Web ACL ARN"
  value       = module.security.waf_web_acl_arn
}

output "s3_bucket_name" {
  description = "S3 Bucket Name for Static Assets"
  value       = module.storage.s3_bucket_name
}

output "rds_endpoint" {
  description = "RDS Instance Endpoint"
  value       = module.storage.rds_endpoint
  sensitive   = true
}

output "vpc_id" {
  description = "VPC ID"
  value       = module.networking.vpc_id
}

output "private_subnet_ids" {
  description = "Private Subnet IDs"
  value       = module.networking.private_subnet_ids
}

output "public_subnet_ids" {
  description = "Public Subnet IDs"
  value       = module.networking.public_subnet_ids
}
