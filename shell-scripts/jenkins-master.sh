#!/bin/bash
# Install_script.sh
# Bash script t\e[1;32mo bootstrap
GREEN=''
## AWS Configure
## Install AWS CLI
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
sudo apt install -y unzip 
unzip awscliv2.zip
sudo ./aws/install

read -p "Enter AWS Access Key ID: " ACCESS_KEY
read -p "Enter AWS Secret Access Key: " SECRET_KEY
read -p "Enter Default Region: " REGION

aws configure set aws_access_key_id "$ACCESS_KEY"
aws configure set aws_secret_access_key "$SECRET_KEY"
aws configure set default.region "$REGION"

echo "AWS CLI configured successfully!"

## Installing Java
sudo apt update -y
sudo apt install -y fontconfig openjdk-21-jre



sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc]" \
  https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null

## Jenkins Installation
sudo apt-get update -y
sudo apt-get install -y jenkins 

## Enabling Jenkins
sudo systemctl enable jenkins
sudo systemctl start jenkins

## Installing Docker 
sudo  apt-get update -y
sudo apt-get install -y docker.io docker-compose-v2 
sudo usermod -aG docker ubuntu

## Installing Kubectl
sudo  apt-get update -y
sudo snap install kubectl --classic

## Installing eksctl
sudo  apt-get update -y
curl --silent --location "https://github.com/weaveworks/eksctl/releases/latest/download/eksctl_$(uname -s)_amd64.tar.gz" | tar xz -C /tmp
sudo mv /tmp/eksctl /usr/local/bin

echo -e "${GREEN} Java Version: $(java -version)"
echo -e "${GREEN} JENKINS Version: $(jenkins --version)"
echo -e "${GREEN} kubectl Version: $(kubectl version)"
echo -e "${GREEN} eksctl Version: $(eksctl version)"
newgrp docker