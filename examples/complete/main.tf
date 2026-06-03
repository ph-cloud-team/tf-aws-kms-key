locals {
  ci_plan_account_id = format("%012d", 0)
}

module "tf_aws_kms_key" {
  source = "../../"

  description        = "Enterprise EKS platform encryption key"
  alias_name         = "dev-eks-platform"
  account_id         = local.ci_plan_account_id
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
