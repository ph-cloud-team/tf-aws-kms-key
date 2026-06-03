############################################
# Input variables for tf-aws-kms-key
############################################

variable "description" {
  description = "Description for the KMS key."
  type        = string
}

variable "alias_name" {
  description = "KMS alias name. The alias/ prefix is optional."
  type        = string

  validation {
    condition     = can(regex("^(alias/)?[a-zA-Z0-9/_-]+$", var.alias_name))
    error_message = "alias_name must be a valid KMS alias path."
  }
}

variable "deletion_window_in_days" {
  description = "Waiting period before AWS KMS deletes the key."
  type        = number
  default     = 30

  validation {
    condition     = var.deletion_window_in_days >= 7 && var.deletion_window_in_days <= 30
    error_message = "deletion_window_in_days must be between 7 and 30."
  }
}

variable "enable_key_rotation" {
  description = "Enable automatic KMS key rotation."
  type        = bool
  default     = true
}

variable "key_usage" {
  description = "Intended cryptographic operations for the key."
  type        = string
  default     = "ENCRYPT_DECRYPT"
}

variable "customer_master_key_spec" {
  description = "Key spec for the KMS key."
  type        = string
  default     = "SYMMETRIC_DEFAULT"
}

variable "multi_region" {
  description = "Create a multi-region KMS key."
  type        = bool
  default     = false
}

variable "policy_json" {
  description = "Optional JSON policy document merged into the generated baseline key policy."
  type        = string
  default     = null
}

variable "account_id" {
  description = "Optional AWS account ID used for the root recovery principal. When null, the module discovers the caller account."
  type        = string
  default     = null

  validation {
    condition     = var.account_id == null || can(regex("^[0-9]{12}$", var.account_id))
    error_message = "account_id must be a 12-digit AWS account ID when provided."
  }
}

variable "key_administrators" {
  description = "IAM principal ARNs allowed to administer the key."
  type        = list(string)
  default     = []
}

variable "key_users" {
  description = "IAM principal ARNs allowed to use the key for cryptographic operations."
  type        = list(string)
  default     = []
}

variable "service_principals" {
  description = "AWS service principals allowed to use the key."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Required enterprise tags applied to supported resources."
  type        = map(string)

  validation {
    condition = alltrue([
      for key in ["Name", "Environment", "Owner", "CostCenter", "Application", "DataClassification"] :
      contains(keys(var.tags), key) && trimspace(var.tags[key]) != ""
    ])
    error_message = "tags must include non-empty Name, Environment, Owner, CostCenter, Application, and DataClassification values."
  }
}
