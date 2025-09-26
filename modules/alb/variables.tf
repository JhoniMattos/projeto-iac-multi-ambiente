variable "alb_subnet_ids" { 
  type = list(string) 
}
variable "target_group_targets" { 
  type = list(string) 
} 

variable "environment" { 
  type = string 
}
