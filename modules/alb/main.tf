resource "aws_lb" "alb" {
  name = "alb-${var.environment}"
  internal = false
  load_balancer_type = "application"
  subnets = var.alb_subnet_ids
  tags = { Name = "alb-${var.environment}" }
}

resource "aws_lb_target_group" "tg" {
  name = "tg-${var.environment}"
  port = 80
  protocol = "HTTP"
  vpc_id = var.vpc_id

  health_check { 
    path = "/"
    protocol = "HTTP" 
  }
}

resource "aws_lb_target_group_attachment" "attach" {
  for_each = toset(var.target_group_targets)
  target_group_arn = aws_lb_target_group.tg.arn
  target_id = each.key
  port = 80
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.alb.arn
  port = 80
  protocol = "HTTP"

  default_action {
    type = "forward"
    target_group_arn = aws_lb_target_group.tg.arn
  }
}

output "alb_dns" { value = aws_lb.alb.dns_name }
