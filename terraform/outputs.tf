output "load_balancer_dns" {
  description = "DNS do Load Balancer"
  value       = aws_lb.app.dns_name
}

output "vpc_id" {
  description = "ID da VPC"
  value       = aws_vpc.main.id
}

output "security_group_id" {
  description = "ID do Security Group"
  value       = aws_security_group.app.id
}