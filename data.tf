############################################
# Data sources for tf-aws-kms-key
############################################

data "aws_caller_identity" "current" {
  count = var.account_id == null ? 1 : 0
}

data "aws_partition" "current" {}

data "aws_iam_policy_document" "this" {
  #checkov:skip=CKV_AWS_109:KMS key policies require Resource "*" because the policy is attached to the key and scope is controlled by the key, principal, and service conditions.
  #checkov:skip=CKV_AWS_111:KMS key policies require Resource "*" because the policy is attached to the key and does not grant account-wide IAM permissions.
  #checkov:skip=CKV_AWS_356:KMS key policy Resource "*" is AWS-recommended syntax for key policies and is scoped to this key attachment.
  source_policy_documents = var.policy_json == null ? [] : [var.policy_json]

  statement {
    sid = "AllowAccountRootAdministration"

    actions = ["kms:*"]

    principals {
      type        = "AWS"
      identifiers = ["arn:${data.aws_partition.current.partition}:iam::${local.account_id}:root"]
    }

    resources = ["*"]
  }

  dynamic "statement" {
    for_each = length(var.key_administrators) == 0 ? [] : [1]

    content {
      sid = "AllowKeyAdministrators"

      actions = [
        "kms:CancelKeyDeletion",
        "kms:Create*",
        "kms:Delete*",
        "kms:Describe*",
        "kms:Disable*",
        "kms:Enable*",
        "kms:Get*",
        "kms:List*",
        "kms:Put*",
        "kms:ReplicateKey",
        "kms:Revoke*",
        "kms:ScheduleKeyDeletion",
        "kms:TagResource",
        "kms:UntagResource",
        "kms:Update*",
      ]

      principals {
        type        = "AWS"
        identifiers = var.key_administrators
      }

      resources = ["*"]
    }
  }

  dynamic "statement" {
    for_each = length(var.key_users) == 0 ? [] : [1]

    content {
      sid = "AllowKeyUsers"

      actions = [
        "kms:Decrypt",
        "kms:DescribeKey",
        "kms:Encrypt",
        "kms:GenerateDataKey",
        "kms:GenerateDataKeyWithoutPlaintext",
        "kms:ReEncrypt*",
      ]

      principals {
        type        = "AWS"
        identifiers = var.key_users
      }

      resources = ["*"]
    }
  }

  dynamic "statement" {
    for_each = length(var.service_principals) == 0 ? [] : [1]

    content {
      sid = "AllowServiceUse"

      actions = [
        "kms:Decrypt",
        "kms:DescribeKey",
        "kms:Encrypt",
        "kms:GenerateDataKey",
        "kms:GenerateDataKeyWithoutPlaintext",
        "kms:ReEncrypt*",
      ]

      principals {
        type        = "Service"
        identifiers = var.service_principals
      }

      resources = ["*"]
    }
  }
}
