############################################
# Local values for tf-aws-kms-key
############################################

locals {
  module_name = "tf-aws-kms-key"

  common_tags = merge(
    {
      ManagedBy = "terraform"
      Module    = local.module_name
    },
    var.tags
  )

  normalized_alias_name = startswith(var.alias_name, "alias/") ? var.alias_name : "alias/${var.alias_name}"
  account_id            = var.account_id == null ? data.aws_caller_identity.current[0].account_id : var.account_id
}
