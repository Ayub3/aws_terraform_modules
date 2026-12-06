variable "cluster_name" {
  description = "The name of the ECS cluster."
  type        = string
}

variable "settings_name" {
  description = "The name of the ECS cluster setting."
  type        = string
}

variable "settings_value" {
  description = "The value of the ECS cluster setting. Valid values: enhanced, enabled, disabled."
  type        = string
  default     = "disabled"
}

variable "create_settings_block" {
  description = "Whether to create the settings block for the ECS cluster."
  type        = bool
  default     = false
}