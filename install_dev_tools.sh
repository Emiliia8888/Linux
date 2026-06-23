#!/bin/bash
set -e echo "=== Updating package list ===" sudo apt update
# Docker
if command -v docker >/dev/null 2>&1; then echo "Docker already installed" else echo "Installing 
    Docker..." sudo apt install -y docker.io sudo systemctl enable docker sudo systemctl start 
    docker
fi
# Docker Compose
if docker compose version >/dev/null 2>&1; then echo "Docker Compose already installed" else echo 
    "Installing Docker Compose..." sudo apt install -y docker-compose-plugin
fi
# Python
if command -v python3 >/dev/null 2>&1; then echo "Python already installed" else echo "Installing 
    Python..." sudo apt install -y python3 python3-pip python3-venv
fi
# pip check
if ! command -v pip3 >/dev/null 2>&1; then echo "Installing pip..." sudo apt install -y python3-pip 
fi
# Django
if python3 -m pip show django >/dev/null 2>&1; then echo "Django already installed" else echo 
    "Installing Django..." python3 -m pip install --user django
fi
echo "=== DONE ==="

