variable "vpc_cidr" {
  type = string
  default = "10.0.0.0/16"
  description = "CIDR da VPC"
}

variable "environment" {
  type = string
}

variable "public_cidrs" {
  type = list(string)
  default = ["10.0.1.0/24","10.0.2.0/24"]
  description = "Lista de CIDRs das subnets públicas"
}

variable "private_cidrs" { 
  type = list(string) 
  default = ["10.0.11.0/24","10.0.12.0/24"]
  description = "Lista de CIDRs das subnets privadas"
}

variable "aws_region" {
  type        = string
  default     = "eu-north-1"
  description = "Região onde os recursos serão criados"
}
