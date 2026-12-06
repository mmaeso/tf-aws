variable "name" {
  description = "Name of the service"
  type        = string
}

variable "cidr_block" {
  description = "CIDR block"
  type        = string

  validation {
    condition     = can(cidrnetmask("${var.vpc_cidr_block}"))
    error_message = "cidr_block must be a valid IPv4 CIDR addres"
  }
}

variable "subnet_specs" {
  description = "Map of subnet configurations to create"

  type = map(object({
    cidr = string
    az   = string
    type = string
    }
  ))

  validation = {
    condition = alltrue([
      for subnet in values(var.subnet_specs) :
      contains(["public", "private"], subnet.type)
    ])
    error_message = "Subnet type must be either 'public' or 'private'."
  }

}