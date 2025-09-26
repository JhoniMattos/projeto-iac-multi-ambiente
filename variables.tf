variable "aws_region" {
  type        = string
  default     = "eu-north-1"
  description = "Região onde os recursos são criados"
}

variable "aws_profile" {
  type    = string
  default = "jhonimattos"
}

variable "environment" {
  type = string
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_cidrs" {
  type    = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_cidrs" {
  type    = list(string)
  default = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "Tipo da instância EC2. Em dev geralmente usamos t3.micro, em staging t3.small e em prod algo mais robusto (ex: t3.medium)."
}


variable "subnet_ids" {
  type        = list(string)
  default     = []
  description = "Lista de IDs das subnets onde as instâncias EC2 serão criadas. Se vazio, deve ser passado no ambiente correspondente."
}

variable "key_name" {
  type        = string
  default     = "jhonimattos"
  description = "Nome do par de chaves (key pair) existente no AWS EC2 para acesso SSH às instâncias."
}
