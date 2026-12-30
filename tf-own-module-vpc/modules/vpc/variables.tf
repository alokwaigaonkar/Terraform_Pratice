variable "vpc_config" {
    description = "to get the cidr and name of the vpc from user"
  type = object({
    cidr_block = string
    name = string
  })

  validation {
    condition = can(cidrnetmask(var.vpc_config.cidr_block))
    error_message = "Invalid CIDR block"
  }
}

variable "subnet_config" {
  description = "get az nad cidr_block for subnets"
  type = map(object({
    cidr_block = string
    public = optional(bool,false)
    az = string 
  }))
validation {
    condition = alltrue([for config in var.subnet_config :can(cidrnetmask(config.cidr_block)) ])
    error_message = "Invalid CIDR block"
  }
}