
variable "env" {
  type        = string
  description = "What env we create"
}

variable "vpc_cidr" {
  type        = string
  description = "Vpc cidr"
}

variable "subnet_cidr" {
  type        = string
  description = "Subnet cidr"
}

variable "subnet_az" {
  type        = string
  description = "Subnet AZ"
}