#!/bin/bash
set -euxo pipefail

# Log all User Data execution
exec > >(tee /var/log/tanaji-userdata.log | logger -t tanaji-userdata -s 2>/dev/console) 2>&1

echo "Starting Tanaji AWS Terraform Lab installation"

# -----------------------------------------
# Install required packages
# -----------------------------------------

dnf install -y python3 python3-pip nginx

# -----------------------------------------
# Create application directory
# -----------------------------------------

mkdir -p /opt/tanaji-app

# -----------------------------------------
# Deploy Flask application
# -----------------------------------------

echo '${app_py}' | base64 -d > /opt/tanaji-app/app.py

# -----------------------------------------
# Deploy Python requirements
# -----------------------------------------

echo '${requirements}' | base64 -d > /opt/tanaji-app/requirements.txt

# -----------------------------------------
# Create Python virtual environment
# -----------------------------------------

python3 -m venv /opt/tanaji-app/venv

# -----------------------------------------
# Install Python dependencies
# -----------------------------------------

/opt/tanaji-app/venv/bin/python -m pip install \
  --no-cache-dir \
  -r /opt/tanaji-app/requirements.txt

# -----------------------------------------
# Set application permissions
# -----------------------------------------

chown -R ec2-user:ec2-user /opt/tanaji-app

# -----------------------------------------
# Install systemd service
# -----------------------------------------

echo '${service_file}' | base64 -d > /etc/systemd/system/tanaji-app.service

chmod 644 /etc/systemd/system/tanaji-app.service

# -----------------------------------------
# Enable and start Flask application
# -----------------------------------------

systemctl daemon-reload

systemctl enable tanaji-app

systemctl start tanaji-app

# -----------------------------------------
# Configure Nginx reverse proxy
# -----------------------------------------

cat > /etc/nginx/conf.d/tanaji-app.conf <<'NGINX'
server {
    listen 80;
    server_name _;

    location / {
        proxy_pass http://127.0.0.1:8000;

        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
NGINX

# -----------------------------------------
# Enable and start Nginx
# -----------------------------------------

nginx -t

systemctl enable nginx

systemctl restart nginx

# -----------------------------------------
# Verify application
# -----------------------------------------

systemctl is-active --quiet tanaji-app

systemctl is-active --quiet nginx

curl --fail --retry 5 --retry-delay 2 \
  http://127.0.0.1/health

echo "Tanaji AWS Terraform Lab installation completed successfully"
