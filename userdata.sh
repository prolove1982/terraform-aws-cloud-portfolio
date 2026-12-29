#!/bin/bash
set -e

dnf update -y
dnf install -y docker

systemctl enable --now docker

aws ecr get-login-password --region us-east-2 | docker login --username AWS --password-stdin 021860012496.dkr.ecr.us-east-2.amazonaws.com

docker pull 021860012496.dkr.ecr.us-east-2.amazonaws.com/flaskapp:v1

docker run -d --name flaskapp --restart unless-stopped -p 5000:5000 021860012496.dkr.ecr.us-east-2.amazonaws.com/flaskapp:v1
