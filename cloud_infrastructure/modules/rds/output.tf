output "minitweet-db-address" {
  value = aws_db_instance.main_db_instance.address
}

output "minitweet-db-endpoint" {
  value = aws_db_instance.main_db_instance.endpoint
}
