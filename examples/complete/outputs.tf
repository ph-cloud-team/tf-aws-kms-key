output "key_id" {
  description = "ID of the KMS key."
  value       = module.tf_aws_kms_key.key_id
}

output "key_arn" {
  description = "ARN of the KMS key."
  value       = module.tf_aws_kms_key.key_arn
}

output "alias_name" {
  description = "KMS alias name."
  value       = module.tf_aws_kms_key.alias_name
}
