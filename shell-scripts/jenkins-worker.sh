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

## Installing Docker
sudo apt update -y
sudo apt install docker.io -y
sudo usermod -aG docker ubuntu

## Installing Trivy
sudo apt update -y
sudo apt-get install wget apt-transport-https gnupg lsb-release -y ## Installing Dependencies
### Add Trivy GPG Key and Repository.
wget -qO - https://aquasecurity.github.io/trivy-repo/deb/public.key | gpg --dearmor | sudo tee /usr/share/keyrings/trivy.gpg > /dev/null
echo "deb [signed-by=/usr/share/keyrings/trivy.gpg] https://aquasecurity.github.io/trivy-repo/deb $(lsb_release -sc) main" | sudo tee -a /etc/apt/sources.list.d/trivy.list
sudo apt update
sudo apt install trivy