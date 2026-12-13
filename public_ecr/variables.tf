variable "about_text" {
  description = "A text description of the repository."
  type        = string
  default     = ""
}

variable "architectures" {
  description = "A list of the architectures that the repository supports."
  type        = list(string)
  default     = []
}

variable "description" {
  description = "A description of the repository."
  type        = string
  default     = ""
}

variable "operating_systems" {
  description = "A list of the operating systems that the repository supports."
  type        = list(string)
  default     = []
}

variable "usage_text" {
  description = "A text description of how to use the repository."
  type        = string
  default     = ""
}

variable "tags" {
  description = "A map of tags to assign to the resource."
  type        = map(string)
  default     = {}
}

variable "image" {
  description = "The path to the image file to be used as the logo for the repository."
  type        = string
  default     = "image.png"
}

variable "repository_name" {
  description = "The name of the public ECR repository."
  type        = string
}
