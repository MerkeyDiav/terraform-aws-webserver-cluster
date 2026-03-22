# outputs.tf for webserver-cluster module
output "alb_dns_name" {
  value       = aws_lb.web_alb.dns_name
  description = "public url for our cluster web server"
}
output "alb_arn" {
  value       = aws_lb.web_alb.arn
  description = "ARN for our ALB"
}
