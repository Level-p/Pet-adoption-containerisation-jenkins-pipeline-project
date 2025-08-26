locals {
  bastion_user_data = <<-EOF
  #!/bin/bash
  echo "${tls_private_key.key.private_key_pem}" >> /home/ec2-user/.ssh/id_rsa  
  sudo yum update -y
  sudo chmod 400 /home/ec2-user/.ssh/id_rsa
  sudo chown ec2-user:ec2-user /home/ec2-user/.ssh/id_rsa
  
  sudo yum install mysql -y

  sudo hostnamectl set-hostname baston

EOF
}