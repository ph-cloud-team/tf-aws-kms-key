# Usage

## EKS Platform Key

```hcl
module "kms_key" {
  source = "../../"

  description        = "Enterprise EKS platform encryption key"
  alias_name         = "dev-eks-platform"
  service_principals = ["eks.amazonaws.com", "logs.us-east-1.amazonaws.com"]

  tags = {
    Name               = "dev-eks-platform-kms"
    Environment        = "dev"
    Owner              = "platform-team"
    CostCenter         = "shared-services"
    Application        = "eks-platform"
    DataClassification = "internal"
  }
}
```

## Consumer Pattern

Pass `key_arn` to downstream modules:

- EKS secrets encryption
- CloudWatch log group encryption
- EBS encryption defaults where appropriate
- S3 bucket encryption when a shared key is required
