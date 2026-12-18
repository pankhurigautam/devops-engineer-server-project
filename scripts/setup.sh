#!/bin/bash

set -e

if [ "$EUID" -ne 0 ]; then
    echo "ERROR: Please run this script using sudo."
    exit 1
fi

echo "Starting DevOps project setup..."

apt update || {
    echo "ERROR: Package update failed."
    exit 1
}

apt install -y python3-venv python3-pip nginx || {
    echo "ERROR: Package installation failed."
    exit 1
}

mkdir -p /opt/devops-app/{app,config,logs,scripts}

echo "SUCCESS: DevOps project setup completed!"
