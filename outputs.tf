# Fayl 3 - Yaradılmış resursların ID məlumatları

output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.lab5_vpc.id
}

output "subnet_id" {
  description = "Subnet ID"
  value       = aws_subnet.lab5_subnet.id
}

output "security_group_id" {
  description = "Security Group ID"
  value       = aws_security_group.lab5_sg.id
}
