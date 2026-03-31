# Production Environment Outputs
# environments/prod/outputs.tf

output "cloudfront_distribution_id" {
  description = "CloudFront Distribution ID"
  value       = module.aws_waf_infrastructure.cloudfront_distribution_id
}

output "cloudfront_domain_name" {
  description = "CloudFront Distribution Domain Name"
  value       = module.aws_waf_infrastructure.cloudfront_domain_name
}

output "load_balancer_dns_name" {
  description = "Load Balancer DNS Name"
  value       = module.aws_waf_infrastructure.load_balancer_dns_name
}

output "api_gateway_url" {
  description = "API Gateway URL"
  value       = module.aws_waf_infrastructure.api_gateway_url
}

output "waf_web_acl_arn" {
  description = "WAF Web ACL ARN"
  value       = module.aws_waf_infrastructure.waf_web_acl_arn
}

output "s3_bucket_name" {
  description = "S3 Bucket Name for Static Assets"
  value       = module.aws_waf_infrastructure.s3_bucket_name
}

output "vpc_id" {
  description = "VPC ID"
  value       = module.aws_waf_infrastructure.vpc_id
}
