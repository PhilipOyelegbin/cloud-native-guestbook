output "server" {
  value       = aws_instance.web_server.public_ip
  description = "Public IP of the web server instance"
}