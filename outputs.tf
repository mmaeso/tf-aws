output "aws_instance_public_dns" {
  description = "Public DNS hostname of EC2 Instance"
  value       = aws_instance.nginx1.public_dns

}

output "vpc_id" {
  description = "ID of the created VPC"
  value       = aws_vpc.app.id
}

output "subnet_id" {
  description = "ID of the created subnet"
  value       = aws_subnet.public_subnet1.id
}