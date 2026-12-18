output "vpc_id" {
  value = aws_vpc.main.id
}

output "private_subnet_ids" {
  value = [
    aws_subnet.private_AZ1.id,
    aws_subnet.private_AZ2.id
  ]
}

output "public_subnet_ids" {
  value = [
    aws_subnet.public_AZ1.id,
    aws_subnet.public_AZ2.id
  ]
}
output "pub_subnet_id" {
  value = aws_subnet.public_AZ1
}
