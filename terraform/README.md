# Terraform AWS WAF Infrastructure

A modular Terraform configuration for deploying a comprehensive AWS Web Application Firewall (WAF) protected infrastructure with CloudFront, load balancing, auto-scaling, and monitoring.

## 🏗️ Architecture Overview

This infrastructure includes:
- **Security**: AWS WAF v2, Shield Advanced, Security Groups
- **Networking**: VPC with public/private subnets, NAT Gateways, VPC Endpoints
- **Compute**: Auto Scaling Groups, Application/Network Load Balancers, Lambda
- **Storage**: S3 for static assets, RDS MySQL with read replicas
- **CDN**: CloudFront with multiple origins
- **Monitoring**: CloudWatch logs, metrics, alarms, and dashboards

## 📁 Project Structure

```
terraform/
├── main.tf                     # Root module orchestration
├── variables.tf               # Global variables
├── outputs.tf                 # Root outputs
├── modules/                   # Reusable modules
│   ├── networking/           # VPC, subnets, gateways
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── security/             # WAF, security groups
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── storage/              # S3, RDS, SSM
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── compute/              # EC2, ALB, NLB, API Gateway, Lambda
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── iam/                  # Roles and policies
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── cdn/                  # CloudFront, Shield
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── monitoring/           # CloudWatch, auto-scaling policies
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
└── environments/             # Environment-specific configurations
    └── prod/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

## 🚀 Quick Start

### Prerequisites

1. **AWS CLI** configured with appropriate permissions
2. **Terraform** >= 1.0 installed
3. **Domain name** for SSL certificate (update variables)

### Deployment Steps

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd terraform
   ```

2. **Configure variables**
   Edit `variables.tf` or create a `terraform.tfvars` file:
   ```hcl
   aws_region   = "us-east-1"
   environment  = "prod"
   project_name = "my-waf-app"
   vpc_cidr     = "10.0.0.0/16"
   domain_name  = "mydomain.com"
   ```

3. **Initialize Terraform**
   ```bash
   terraform init
   ```

4. **Plan the deployment**
   ```bash
   terraform plan
   ```

5. **Apply the configuration**
   ```bash
   terraform apply
   ```

### Environment-Specific Deployment

For production environment:
```bash
cd environments/prod
terraform init
terraform plan
terraform apply
```

## 🔧 Module Details

### Networking Module
- **VPC**: Isolated network with DNS support
- **Subnets**: Public (2), Private (2), Database (2) across AZs
- **Gateways**: Internet Gateway, NAT Gateways
- **Endpoints**: S3 Gateway, Lambda Interface endpoints

### Security Module
- **WAF v2**: Rate limiting, SQL injection, XSS protection
- **Security Groups**: Tiered security (web, app, database)
- **Managed Rules**: AWS Core Rule Set, Bot Control

### Storage Module
- **S3**: Encrypted bucket with versioning for static assets
- **RDS**: MySQL 8.0 with Multi-AZ, automated backups
- **SSM**: Secure parameter storage

### Compute Module
- **Auto Scaling**: Dynamic EC2 scaling (2-10 instances)
- **Load Balancers**: ALB (Layer 7), NLB (Layer 4)
- **API Gateway**: REST API with Lambda integration
- **ACM**: SSL/TLS certificates

### IAM Module
- **Lambda Role**: Execution permissions and VPC access
- **EC2 Role**: SSM and CloudWatch permissions
- **RDS Monitoring**: Enhanced monitoring role

### CDN Module
- **CloudFront**: Global CDN with multiple origins
- **Origins**: S3 static, ALB dynamic, API Gateway
- **Shield**: DDoS protection for CloudFront and ALB

### Monitoring Module
- **CloudWatch**: Centralized logging and metrics
- **Auto Scaling**: CPU-based scaling policies
- **Alarms**: Automated scaling triggers
- **Dashboard**: Unified monitoring view

## 🔒 Security Features

### WAF Protection
- Rate limiting (2000 requests/5 min per IP)
- SQL injection prevention
- Cross-site scripting (XSS) protection
- Bot control and management
- Known bad inputs blocking

### Network Security
- Private subnets for application tier
- Database isolation in dedicated subnets
- Security group rules with least privilege
- VPC endpoints for private AWS service access

### Encryption
- S3 server-side encryption (AES-256)
- RDS encryption at rest
- SSL/TLS for all traffic via CloudFront and ALB

## 📊 Monitoring & Observability

### CloudWatch Metrics
- Application Load Balancer performance
- Auto Scaling Group health
- WAF blocked/allowed requests
- Lambda function execution

### Logging
- WAF request logs
- API Gateway access logs
- Lambda function logs
- Application load balancer logs

### Alerting
- CPU utilization thresholds
- Auto scaling actions
- Application health checks

## 🔄 Auto Scaling Configuration

### Scaling Policies
- **Scale Up**: +2 instances when CPU > 80% for 2 periods
- **Scale Down**: -1 instance when CPU < 20% for 2 periods
- **Cooldown**: 5-minute intervals between scaling actions

### Health Checks
- ELB health checks for auto scaling
- Target group health checks for load balancing
- Multi-AZ database with automatic failover

## 🌐 CloudFront Behaviors

### Static Content (`/`)
- **Origin**: S3 bucket
- **Caching**: Long TTL (1 hour default, 24 hours max)
- **Compression**: Enabled

### API Calls (`/api/*`)
- **Origin**: API Gateway
- **Caching**: Minimal (no default TTL)
- **Headers**: Authorization, Host forwarded

### Dynamic Content (`/app/*`)
- **Origin**: Application Load Balancer
- **Caching**: Medium TTL (24 hours default)
- **Cookies**: All forwarded

## 💡 Customization

### Adding New Environments
1. Create new directory: `environments/<env-name>/`
2. Copy files from `environments/prod/`
3. Update variables for the new environment
4. Deploy: `cd environments/<env-name> && terraform apply`

### Modifying Resources
Each module can be customized independently:
- **Scaling**: Update Auto Scaling Group parameters
- **Security**: Modify WAF rules in security module
- **Networking**: Adjust CIDR blocks and subnet configuration
- **Storage**: Change RDS instance types and storage

### Adding Custom Policies
Add new IAM policies in the `iam` module:
```hcl
resource "aws_iam_policy" "custom_policy" {
  name = "${var.project_name}-custom-policy"
  # ... policy configuration
}
```

## 🚨 Important Notes

### Security Considerations
- **Database Password**: Currently hardcoded - use AWS Secrets Manager in production
- **SSL Certificate**: Requires DNS validation for your domain
- **Shield Advanced**: Requires AWS Enterprise support plan

### Cost Optimization
- **Reserved Instances**: Consider for predictable workloads
- **S3 Storage Classes**: Implement lifecycle policies
- **CloudWatch Logs**: Set appropriate retention periods

### Backup & Recovery
- **RDS**: Automated backups with 7-day retention
- **S3**: Versioning enabled for point-in-time recovery
- **State**: Configure remote state backend for team collaboration

## 📈 Outputs

After deployment, you'll receive:
- CloudFront distribution URL
- Load balancer DNS name
- API Gateway endpoint
- S3 bucket name for static assets
- VPC and subnet IDs

## 🤝 Contributing

1. Follow the module structure
2. Include variables and outputs for each module
3. Add appropriate tags to all resources
4. Test in development environment first
5. Update documentation for new features

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.
