############################################
# Outputs for tf-aws-kms-key
############################################

output "module_name" {
  description = "Name of the Terraform module."
  value       = local.module_name
}

output "key_id" {
  description = "ID of the KMS key."
  value       = aws_kms_key.this.key_id
}

output "key_arn" {
  description = "ARN of the KMS key."
  value       = aws_kms_key.this.arn
}

output "alias_name" {
  description = "KMS alias name."
  value       = aws_kms_alias.this.name
}

output "alias_arn" {
  description = "ARN of the KMS alias."
  value       = aws_kms_alias.this.arn
}
