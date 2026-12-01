variable "s3_bucket_name" {
  description = "The name of the S3 bucket."
  type        = string
}

variable "s3_bucket_acl" {
  description = "The ACL of the S3 bucket."
  type        = string
  default     = "private"
}

variable "s3_bucket_versioning" {
  description = "Specifies whether versioning is enabled for the S3 bucket."
  type        = bool
  default     = true
}

variable "s3_bucket_encryption" {
  description = "Specifies the server-side encryption configuration for the S3 bucket."
  type        = string
  default     = "AES256"
}

variable "s3_bucket_tags" {
  description = "A map of tags to assign to the S3 bucket."
  type        = map(string)
  default     = {}
}

variable "s3_bucket_policy" {
  description = "The policy to apply to the S3 bucket."
  type        = string
  default     = null
}

variable "s3_bucket_cors_allowed_headers" {
  description = "A list of allowed headers for CORS configuration."
  type        = list(string)
  default     = []
}

variable "s3_bucket_cors_allowed_methods" {
  description = "A list of allowed methods for CORS configuration."
  type        = list(string)
  default     = []
}

variable "s3_bucket_cors_allowed_origins" {
  description = "A list of allowed origins for CORS configuration."
  type        = list(string)
  default     = []
}

variable "s3_bucket_cors_expose_headers" {
  description = "A list of headers to expose for CORS configuration."
  type        = list(string)
  default     = []
}

variable "s3_bucket_cors_max_age_seconds" {
  description = "The maximum age in seconds for CORS configuration."
  type        = number
  default     = 3000
}

variable "s3_bucket_block_public_acls" {
  description = "Whether to block public ACLs for the S3 bucket."
  type        = bool
  default     = true
}

variable "s3_bucket_block_public_policy" {
  description = "Whether to block public policies for the S3 bucket."
  type        = bool
  default     = true
}

variable "s3_bucket_ignore_public_acls" {
  description = "Whether to ignore public ACLs for the S3 bucket."
  type        = bool
  default     = true
}

variable "s3_bucket_restrict_public_buckets" {
  description = "Whether to restrict public buckets for the S3 bucket."
  type        = bool
  default     = true
}

variable "s3_bucket_lifecycle_enabled" {
  description = "Whether to enable lifecycle configuration for the S3 bucket."
  type        = bool
  default     = false
}

variable "s3_bucket_lifecycle_prefix" {
  description = "The prefix for the lifecycle rule."
  type        = string
  default     = ""
}

variable "s3_bucket_expiration_days" {
  description = "The number of days after which objects expire."
  type        = number
  default     = 30
}

variable "s3_bucket_logging_enabled" {
  description = "Whether to enable logging for the S3 bucket."
  type        = bool
  default     = false
}

variable "s3_bucket_logging_target_bucket" {
  description = "The target bucket for logging."
  type        = string
  default     = null
}

variable "s3_bucket_logging_target_prefix" {
  description = "The target prefix for logging."
  type        = string
  default     = null
}

variable "s3_bucket_website_enabled" {
  description = "Whether to enable website hosting for the S3 bucket."
  type        = bool
  default     = false
}

variable "s3_bucket_website_index_document" {
  description = "The index document for website hosting."
  type        = string
  default     = "index.html"
}

variable "s3_bucket_website_error_document" {
  description = "The error document for website hosting."
  type        = string
  default     = "error.html"
}

variable "s3_bucket_ownership_controls_enabled" {
  description = "Whether to enable ownership controls for the S3 bucket."
  type        = bool
  default     = false
}

variable "s3_bucket_object_ownership" {
  description = "The object ownership setting for the S3 bucket."
  type        = string
  default     = "BucketOwnerPreferred"
}

variable "s3_bucket_tags" {
  description = "A map of tags to assign to the S3 bucket."
  type        = map(string)
  default     = {}
}