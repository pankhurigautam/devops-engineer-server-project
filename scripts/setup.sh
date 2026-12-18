set -e

apt update
apt install -y python3-venv python3-pip nginx

mkdir -p /opt/devops-app/{app,config,logs,scripts}

echo "DevOps project setup completed!"
