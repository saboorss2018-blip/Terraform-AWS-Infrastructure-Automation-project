variable "ami_id" {
  type        = string
  description = "descri  ption"
}

variable "instance_type" {
  type        = string
  description = "Instance type of myec2"
}

variable "subnet_id" {
  type        = string
  description = "Subnet id of myec2"
}

variable "instance_count" {
  type        = number
  default     = 1
  description = "Num of ec2 to be create"
}

variable "env" {
  type        = string
  description = "What env we create"
}