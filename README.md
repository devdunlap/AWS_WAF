# AWS WAF Architecture with Static Content & Load Balancing

This repository contains a comprehensive AWS Web Application Firewall (WAF) implementation featuring static content delivery, advanced load balancing, and multi-tier security architecture.

## Architecture Overview

![AWS WAF Architecture](./architecture-diagram.svg)

## Key Features

### 🛡️ Security Layer
- **AWS Shield Advanced**: Enterprise-grade DDoS protection
- **AWS WAF v2**: Comprehensive web application firewall
  - Rate limiting to prevent abuse
  - IP whitelisting/blacklisting for access control
  - SQL injection protection
  - Cross-site scripting (XSS) protection
  - Advanced bot control and management

### 🌐 Static Content Delivery
- **S3 Static Hosting**: Dedicated bucket for static web content (HTML, CSS, JavaScript)
- **S3 Origin Bucket**: Separate bucket for media files and assets
- **CloudFront Integration**: Global CDN with multiple origin support
- **Route 53**: DNS management with health checks and failover

### ⚖️ Load Balancing Architecture
- **Application Load Balancer (ALB)**: Layer 7 load balancing
  - HTTP/HTTPS traffic distribution
  - Path-based and host-based routing
  - Target group health checks
  - SSL termination
- **Network Load Balancer (NLB)**: Layer 4 load balancing
  - High-performance TCP/UDP traffic
  - Static IP addresses
  - Ultra-low latency

### 🏗️ Network Architecture
- **VPC**: Isolated network environment (10.0.0.0/16)
- **Multi-AZ Setup**: High availability across multiple availability zones
- **Public Subnets (10.0.1.0/24, 10.0.2.0/24)**: Internet-facing resources
- **Private Subnets (10.0.10.0/24, 10.0.20.0/24)**: Application instances
- **Database Subnets (10.0.30.0/24, 10.0.40.0/24)**: Isolated database layer
- **NAT Gateways**: Secure outbound internet access for private resources

### 💻 Compute & Application Layer
- **API Gateway**: Managed REST/HTTP API service with caching
- **Lambda Functions**: Serverless compute for API backends
- **EC2 Auto Scaling Groups**: Automatically scales based on demand
- **Application Load Balancer Target Groups**: Health-checked backend pools

### 🗄️ Data Layer
- **RDS Primary**: Master database in AZ-1
- **RDS Read Replica**: High-availability replica in AZ-2
- **Cross-AZ Replication**: Automatic data synchronization

### 📊 Monitoring & Observability
- **CloudWatch**: Centralized logging and monitoring
  - WAF metrics and blocked requests
  - Load balancer performance metrics
  - API Gateway request/response analytics
  - Custom application metrics

## Traffic Flow

### Static Content Flow
1. **DNS Resolution**: Route 53 resolves domain to CloudFront
2. **CDN Delivery**: CloudFront serves cached content from edge locations
3. **Origin Fetch**: Cache misses fetch from S3 static hosting or origin buckets
4. **Security**: All traffic protected by AWS Shield and WAF

### Dynamic Content Flow
1. **User Request**: Traffic enters through CloudFront
2. **Security Filtering**: AWS Shield and WAF process requests
3. **Load Balancing**: ALB distributes traffic to healthy targets
4. **Application Processing**: EC2 instances or Lambda functions handle requests
5. **Database Access**: Applications connect to RDS through private subnets

### API Traffic Flow
1. **API Gateway**: Manages REST/HTTP API requests
2. **Lambda Integration**: Serverless functions process API calls
3. **Database Operations**: Lambda functions access RDS securely
4. **Response Caching**: API Gateway caches frequent responses

## Security Features

- **DDoS Protection**: AWS Shield Advanced with 24/7 support
- **Web Application Firewall**: Configurable rules for common attacks
- **Network Isolation**: Private subnets with no direct internet access
- **Security Groups**: Granular firewall rules at instance level
- **IAM Integration**: Role-based access control for all services
- **Encryption**: Data encrypted in transit and at rest

## High Availability & Scalability

- **Multi-AZ Deployment**: Resources distributed across availability zones
- **Auto Scaling**: Automatic capacity adjustment based on demand
- **Load Balancer Health Checks**: Continuous monitoring of backend health
- **Database Replication**: Real-time data synchronization across AZs
- **CDN Global Distribution**: Content delivered from nearest edge location

## Cost Optimization

- **S3 Storage Classes**: Intelligent tiering for cost-effective storage
- **CloudFront Caching**: Reduced origin requests and improved performance
- **Auto Scaling**: Pay only for resources you need
- **Reserved Instances**: Cost savings for predictable workloads
- **Lambda Serverless**: No idle compute costs
