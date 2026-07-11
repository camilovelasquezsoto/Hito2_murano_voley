output "target_group_arn" {
  value       = aws_lb_target_group.app.arn
  description = "ARN del Target Group."
}

output "alb_dns_name" {
  value       = aws_lb.main.dns_name
  description = "DNS del ALB."
}

output "listener_arn" {
  value       = aws_lb_listener.http.arn
  description = "ARN del Listener HTTP."
}
