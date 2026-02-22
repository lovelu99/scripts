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


sudo dnf install git maven java-21-amazon-corretto -y
sudo wget -O /etc/yum.repos.d/jenkins.repo \
    https://pkg.jenkins.io/rpm-stable/jenkins.repo
sudo rpm --import https://pkg.jenkins.io/rpm-stable/jenkins.io-2026.key
sudo dnf update 
sudo dnf install jenkins -y
sudo systemctl enable jenkins
sudo systemctl start jenkins
sudo systemctl status jenkins



