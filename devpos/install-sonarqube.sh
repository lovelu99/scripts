#!/bin/bash
set -euxo pipefail
cd /opt
sudo wget https://binaries.sonarsource.com/Distribution/sonarqube/sonarqube-26.2.0.119303.zip
sudo apt-get install unzip openjdk-21-jre -y
sudo unzip sonarqube-26.2.0.119303.zip -d /opt/sonar
sudo useradd sonar
sudo chown -R sonar:sonar /opt/sonar/ 
sudo -u sonar bash -c "/opt/sonar/sonarqube-26.2.0.119303/bin/linux-x86-64/sonar.sh start"

# to run sonar after restart
# sudo -u sonar /opt/sonar/sonarqube-26.2.0.119303/bin/linux-x86-64/sonar.sh start
