# output "jenkins_url" {
#   description = "Jenkins url"
#   value = "${aws_instance.jenkins_server.public_ip}:8080"
# }

output "public_ip" {
  value = {for instance in aws_instance.jenkins_server:
              instance.public_ip => instance.public_ip
  }
}

# output "ssh_command" {
#   value     = "ssh -i ${path.root}/terra-key ubuntu@${aws_instance.jenkins_server.public_ip}"
#   sensitive = false
# }

