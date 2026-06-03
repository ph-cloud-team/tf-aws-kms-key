# Security

## Controls

- Key rotation is enabled by default.
- Deletion window defaults to the maximum 30 days.
- Key policy is explicit and generated.
- Public principal access is not used.
- Optional service principal access is scoped to common cryptographic operations.

## KMS Policy Scope

AWS KMS key policies use `Resource = "*"` to refer to the KMS key that the policy is attached to. This module keeps that AWS-native policy shape and constrains access with explicit principals, operation sets, and service-principal inputs. The Checkov suppressions on the generated policy document are limited to this KMS key-policy behavior and should not be copied to identity policies.

## Operational Notes

KMS key deletion is destructive and delayed by AWS. For production keys, prefer disabling access and rotating consumers before scheduling deletion. Service principals should be added only for services that require direct key use, such as EKS secrets encryption or CloudWatch Logs encryption.
