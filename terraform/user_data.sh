#!/bin/bash
yum update -y
yum install -y docker

systemctl start docker
systemctl enable docker

usermod -a -G docker ec2-user

# Instalar Docker Compose
curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose

# Executar aplicação
docker run -d -p 80:5000 --name flask-app ${docker_image}

# Configurar logs
yum install -y awslogs
systemctl start awslogsd
systemctl enable awslogsd