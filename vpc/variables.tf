variable "region" {
  type        = string
  description = "The AWS region to create resources in."
}

variable "vpc" {
  type = list(object({
    cidr_block           = string
    enabqle_dns_support  = bool
    enable_dns_hostnames = bool
  }))
  description = "A list of VPCs to create."
}

variable "public_subnets" {
  type = list(object({
    cidr_block              = string
    availability_zone       = string
    map_public_ip_on_launch = bool
  }))
  description = "A list of public subnets to create."
}

variable "private_subnets" {
  type = list(object({
    cidr_block        = string
    availability_zone = string
  }))
  description = "A list of private subnets to create."
}

variable "create_public_subnets" {
  type        = bool
  description = "Whether to create public subnets."
  default     = true
}

variable "create_private_subnets" {
  type        = bool
  description = "Whether to create private subnets."
  default     = true
}

variable "create_nat_gateways" {
  type        = bool
  description = "Whether to create NAT gateways."
  default     = true
}

variable "create_endpoints" {
  type        = bool
  description = "Whether to create VPC interface endpoints."
  default     = true
}