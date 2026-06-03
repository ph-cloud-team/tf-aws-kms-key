# Architecture

## Resource Model

This module owns one customer-managed KMS key and one alias.

- `aws_kms_key.this` creates the CMK.
- `aws_kms_alias.this` creates a stable alias for consumers.
- `data.aws_iam_policy_document.this` generates the baseline key policy.

## Boundaries

The module does not create IAM roles, grants, secrets, log groups, buckets, or EKS resources. Those modules consume the exported `key_arn`.

## Design

The policy always includes account root as the recovery administration path. Additional administrators, users, and service principals are additive inputs so live repositories can grant only what each workload needs.
