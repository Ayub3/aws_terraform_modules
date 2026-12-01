output {
    value = aws_db_instance.main.id
}

output "db_instance_endpoint" {
    value = aws_db_instance.main.endpoint
}

output "db_instance_arn" {
    value = aws_db_instance.main.arn
}
