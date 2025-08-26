locals {
  jenkins_user_data = <<-EOF
#!/bin/bash
sudo yum update -y
sudo yum install wget -y
sudo yum install maven -y
sudo yum install git -y
sudo wget -O /etc/yum.repos.d/jenkins.repo https://pkg.jenkins.io/redhat-stable/jenkins.repo
sudo rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key
sudo yum upgrade -y
sudo yum install java-17-openjdk -y
sudo yum install jenkins -y
sudo sed -i 's/^User=jenkins/User=root/' /usr/lib/systemd/system/jenkins.service
sudo systemctl daemon-reload
sudo systemctl start jenkins
sudo systemctl enable jenkins
sudo hostnamectl set-hostname Jenkins

TRIVY_TAR="trivy_v0.64.1#v_Linux-64bit.tar.gz"
wget "https://github.com/aquasecurity/trivy/releases/download/v0.64.1/trivy_0.64.1_Linux-64bit.tar.gz"
tar -zxvf trivy_0.64.1_Linux-64bit.tar.gz
sudo mv trivy /usr/local/bin/
rm -f trivy_0.64.1_Linux-64bit.tar.gz
wget https://github.com/open-telemetry/opentelemetry-collector-releases/releases/download/v0.106.1/otelcol_0.106.1_linux_amd64.rpm
sudo rpm -ivh otelcol_0.106.1_linux_amd64.rpm

# Install Checkov for security scanning
python3 -m pip install --upgrade pip
python3 -m pip install --user checkov --quiet

# Add Checkov to PATH for all users
echo 'export PATH=$PATH:$(python3 -m site --user-base)/bin' | sudo tee -a /etc/profile.d/checkov.sh

# Reload PATH
source /etc/profile.d/checkov.sh

# Verify Checkov installation
checkov --version || echo "Checkov installation failed"

curl -Ls https://download.newrelic.com/install/newrelic-cli/scripts/install.sh | bash && sudo NEW_RELIC_API_KEY=${var.newrelic_key} NEW_RELIC_ACCOUNT_ID=${var.newrelic_account_id} /usr/local/bin/newrelic install -y
EOF
}