# tf-aws-kms-key

Enterprise Terraform module for creating customer-managed AWS KMS keys with secure defaults and explicit key policy ownership.

## What This Module Creates

- KMS customer-managed key
- KMS alias
- Generated baseline key policy
- Optional key administrator principals
- Optional key user principals
- Optional AWS service principals
- Enterprise tags

## Enterprise Defaults

- Automatic key rotation enabled.
- Deletion window defaults to 30 days.
- Explicit key policy is always generated.
- Account root retains administrative recovery path.
- Public principals are not used.
- Required enterprise tags are validated.

## Checkov Notes

The generated key policy intentionally uses `Resource = "*"` inside the KMS key policy document. For AWS KMS key policies, that syntax is scoped to the key the policy is attached to; it is not an account-wide IAM permission grant. The module keeps targeted Checkov suppressions for `CKV_AWS_109`, `CKV_AWS_111`, and `CKV_AWS_356` on the policy document with this KMS-specific justification.

## Usage

```hcl
module "kms_key" {
  source  = "gitlab.midhtech.local/cloud_team/tf-modules/aws/security/tf-aws-kms-key/aws"
  version = "1.0.0"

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

## Inputs

| Name | Description | Default |
| --- | --- | --- |
| `description` | KMS key description | required |
| `alias_name` | Alias name, with or without `alias/` prefix | required |
| `deletion_window_in_days` | Key deletion waiting period | `30` |
| `enable_key_rotation` | Enable automatic key rotation | `true` |
| `key_usage` | KMS key usage | `ENCRYPT_DECRYPT` |
| `customer_master_key_spec` | KMS key spec | `SYMMETRIC_DEFAULT` |
| `multi_region` | Create a multi-region key | `false` |
| `policy_json` | Optional policy JSON merged into generated policy | `null` |
| `account_id` | Optional AWS account ID for the root recovery principal; when null, discovered from caller identity | `null` |
| `key_administrators` | IAM principal ARNs allowed to administer the key | `[]` |
| `key_users` | IAM principal ARNs allowed to use the key | `[]` |
| `service_principals` | AWS service principals allowed to use the key | `[]` |
| `tags` | Required enterprise tags | required |

## Outputs

| Name | Description |
| --- | --- |
| `key_id` | KMS key ID |
| `key_arn` | KMS key ARN |
| `alias_name` | KMS alias name |
| `alias_arn` | KMS alias ARN |

## Policy Coverage

This module is designed to satisfy:

- `aws/kms/key-rotation.rego`
- `aws/kms/deletion-window.rego`
- `aws/kms/key-policy.rego`
- `aws/common/required-tags.rego`
- `aws/common/naming-standards.rego`
- `aws/common/data-classification.rego`

## Documentation

- [Architecture](docs/architecture.md)
- [Security](docs/security.md)
- [Usage](docs/usage.md)
