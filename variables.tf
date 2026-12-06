variable "aws_region" {
  description = "AWS region for the landing zone."
  type        = string
  default     = "eu-west-1"
}

variable "environment" {
  description = "Deployment environment."
  type        = string
  default     = "dev"
}

variable "project" {
  description = "Project identifier used for naming and tagging."
  type        = string
}

variable "company" {
  description = "Company name"
  type        = string
  default     = "Adatum"
}

variable "billing_code" {
  description = "Billing code for the project"
  type        = string
}

variable "vpc_cidr_block" {
  description = "CIDR block for VPC"
  type        = string

  validation {
    condition     = can(cidrnetmask("${var.vpc_cidr_block}"))
    error_message = "vpc_cidr_block must be a valid IPv4 CIDR addres"
  }
}

variable "vpc_subnet_cidr" {
  description = "The CIDR block for the public subnet"
  type        = string
  default     = "10.0.0.0/24"

  validation {
    condition     = can(cidrnetmask("${var.vpc_subnet_cidr}"))
    error_message = "vpc_subnet_cidr must be a valid IPv4 CIDR addres"
  }
}

variable "enable_dns_hostnames" {
  description = "Enable DNS hostname resolution for VPC"
  type        = bool
  default     = true
}

variable "map_public_ip_on_launch" {
  description = "Whether to map public IPs on launch for the subnet"
  type        = bool
  default     = true
}

variable "ec2_instance_type" {
  description = "The type of EC2 instance to launch"
  type        = string
  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium"], var.ec2_instance_type)
    error_message = "Instance type must be t3.micro, t3.small, or t3.medium."
  }
}

variable "http_port" {
  description = "The HTTP port for the application"
  type        = number
}

variable "team" {
  description = "Team Name"
  type        = string
  default     = "Dev"
}