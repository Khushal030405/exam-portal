#!/bin/bash
# ─── EC2 User Data Script ─────────────────────────────────────────────────────
# Paste this in "Advanced Details > User Data" when launching your EC2 instance.
# It automatically installs everything and starts the app on boot.

set -e

# 1. Update system
yum update -y

# 2. Install Python 3 & pip
yum install -y python3 python3-pip git

# 3. Clone your project (replace with your actual GitHub repo URL)
cd /home/ec2-user
git clone https://github.com/YOUR_USERNAME/exam-portal.git
cd exam-portal

# 4. Install dependencies
pip3 install -r requirements.txt

# 5. Set environment variables (replace with your actual RDS values)
export DB_HOST="YOUR-RDS-ENDPOINT.rds.amazonaws.com"
export DB_USER="admin"
export DB_PASS="YourPassword123"
export DB_NAME="examresults"

# 6. Write env vars to /etc/environment so they persist across reboots
cat >> /etc/environment <<EOF
DB_HOST="YOUR-RDS-ENDPOINT.rds.amazonaws.com"
DB_USER="admin"
DB_PASS="YourPassword123"
DB_NAME="examresults"
EOF

# 7. Start Flask app with Gunicorn (production-grade WSGI server)
#    Binds to port 80 so it works directly with the Load Balancer
gunicorn --bind 0.0.0.0:80 --workers 4 --daemon app:app

echo "✅ Exam Portal is running!"