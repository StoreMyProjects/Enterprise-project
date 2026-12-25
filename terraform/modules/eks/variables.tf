variable "name" {
  type = string
}

variable "region" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "public_subnet_ids" {
  type = list(string)
}

# variable "node_instance_type" {
#   default = "t3.small"
# }

variable "enable_secondary_node_group" {
  description = "Create a second node group for a blue/green node migration"
  type        = bool
  default     = false
}

variable "secondary_node_instance_type" {
  description = "Instance type for the optional secondary node group"
  type        = string
  default     = "t3.medium"
}

variable "desired_capacity" {
  default = 2
}

variable "max_capacity" {
  default = 3
}

variable "min_capacity" {
  default = 1
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "endpoint_public_access" {
  description = "Enable public access to EKS API"
  type        = bool
  default     = true
}

variable "public_access_cidrs" {
  description = "CIDR blocks allowed to access EKS public endpoint"
  type        = list(string)
  default     = []
}