output "ansible_output" {
  value = aws_instance.team2-ansible.public_ip
}

output "stage-docker-server" {
  value = aws_instance.stage_Docker.private_ip
}


output "nexus_output" {
  value = aws_instance.team2-nexus-server.public_ip
}

output "bastion_host_public_ip" {
  value = aws_instance.team_2_bastion_host.public_ip
}

output "jenkins_output" {
  value = aws_instance.team_2_jenkins_server.public_ip
}

output "sonaqube_output" {
  value = aws_instance.team_2_sonarqube.public_ip
}

output "prod-docker-server" {
  value = aws_instance.prod_Docker.private_ip
}