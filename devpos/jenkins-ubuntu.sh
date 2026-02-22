#!/bin/bash
set -euxo pipefail
# Create a 4GB file 
sudo fallocate -l 4G /swapfile 
# Secure it (Only root should read/write) 
sudo chmod 600 /swapfile 
# Setup swap area 
sudo mkswap /swapfile 
# Enable it 
sudo swapon /swapfile 
# Make it permanent (add to fstab if not already there)
#echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab
grep -q '/swapfile' /etc/fstab || echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab


sudo apt-get update 
sudo apt-get upgrade -y
sudo apt-get install git maven fontconfig openjdk-21-jre -y

sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc]" \
  https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null
sudo apt-get update
sudo apt-get install jenkins -y


sudo systemctl enable jenkins
sudo systemctl start jenkins
sudo systemctl status jenkins



