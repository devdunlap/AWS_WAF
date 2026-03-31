#!/bin/bash
# Deploy AWS WAF Infrastructure
# Usage: ./deploy.sh [environment] [action]
# Example: ./deploy.sh prod apply

set -e

ENVIRONMENT=${1:-prod}
ACTION=${2:-plan}

echo "🚀 Deploying AWS WAF Infrastructure"
echo "Environment: $ENVIRONMENT"
echo "Action: $ACTION"
echo "========================"

# Validate environment
if [ ! -d "environments/$ENVIRONMENT" ]; then
    echo "❌ Environment '$ENVIRONMENT' not found!"
    echo "Available environments:"
    ls -1 environments/
    exit 1
fi

# Navigate to environment directory
cd "environments/$ENVIRONMENT"

# Initialize Terraform
echo "📦 Initializing Terraform..."
terraform init

# Validate configuration
echo "✅ Validating configuration..."
terraform validate

# Format code
echo "🎨 Formatting code..."
terraform fmt -recursive

case $ACTION in
    "plan")
        echo "📋 Planning deployment..."
        terraform plan
        ;;
    "apply")
        echo "🚀 Applying configuration..."
        terraform plan
        read -p "Do you want to proceed with apply? (yes/no): " confirm
        if [ "$confirm" = "yes" ]; then
            terraform apply
        else
            echo "❌ Deployment cancelled"
            exit 1
        fi
        ;;
    "destroy")
        echo "💥 Planning destruction..."
        terraform plan -destroy
        read -p "Are you sure you want to destroy? (yes/no): " confirm
        if [ "$confirm" = "yes" ]; then
            terraform destroy
        else
            echo "❌ Destruction cancelled"
            exit 1
        fi
        ;;
    "output")
        echo "📊 Showing outputs..."
        terraform output
        ;;
    *)
        echo "❌ Unknown action: $ACTION"
        echo "Available actions: plan, apply, destroy, output"
        exit 1
        ;;
esac

echo "✅ Complete!"
