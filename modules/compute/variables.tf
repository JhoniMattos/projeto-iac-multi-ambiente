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

variable "environment" {
  type        = string
  description = "Nome do ambiente (ex: dev, staging, prod). Usado para nomear recursos e aplicar configurações específicas."
}

variable "key_name" {
  type        = string
  default     = "jhonimattos"
  description = "Nome do par de chaves (key pair) existente no AWS EC2 para acesso SSH às instâncias."
}

variable "vpc_id" {
  type = string
}

variable "network_private_subnet_ids" {
  type = list(string)
  description = "IDs das subnets privadas criadas pelo módulo network."
}



