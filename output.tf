output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value       = [aws_subnet.public.id, aws_subnet.public2.id]
}

output "web_security_group_id" {
  description = "Web Security Group ID"
  value       = aws_security_group.web_sg.id
}


#output "alb_dns_name" {
#  description = "DNS name of the ALB"
#  value       = aws_lb.flask_alb.dns_name
#}
