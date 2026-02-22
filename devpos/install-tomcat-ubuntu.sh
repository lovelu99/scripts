#!/bin/bash
set -euxo pipefail
TOMCAT_LOCATION="/opt/tomcat"
sudo apt update
sudo apt upgrade -y
sudo apt install openjdk-21-jre -y
sudo wget https://dlcdn.apache.org/tomcat/tomcat-11/v11.0.18/bin/apache-tomcat-11.0.18.tar.gz
sudo tar -zxvf apache-tomcat-11.0.18.tar.gz
sudo mv apache-tomcat-11.0.18 $TOMCAT_LOCATION
TOMCAT_BIN="$TOMCAT_LOCATION/bin"
TOMCAT_USERS_FILE="$TOMCAT_LOCATION/conf/tomcat-users.xml"
TOMCAT_CONTEXT_FILE="$TOMCAT_LOCATION/webapps/manager/META-INF/context.xml"

sudo cp "$TOMCAT_CONTEXT_FILE" "${TOMCAT_CONTEXT_FILE}.bak"
sudo cp "$TOMCAT_USERS_FILE" "${TOMCAT_USERS_FILE}.bak"
if ! grep -q 'username="tomcat"' "$TOMCAT_USERS_FILE"; then # Check if the user already exists
  sudo sed -i '/<\/tomcat-users>/i\
  <role rolename="manager-gui"/>\
  <role rolename="manager-script"/>\
  <user username="tomcat" password="root123" roles="manager-gui,manager-script"/>\
  ' "$TOMCAT_USERS_FILE" # Insert the user before the closing tag
fi

sudo sed -i '/org\.apache\.catalina\.valves\.RemoteCIDRValve/{N;d;}' "$TOMCAT_CONTEXT_FILE"  # Remove existing RemoteCIDRValve lines
sudo sh $TOMCAT_BIN/startup.sh
echo "Tomcat is running on port 8080. Access it at http://serverip:8080 and manager at http://serverip:8080/manager with username 'tomcat' and password 'root123'."