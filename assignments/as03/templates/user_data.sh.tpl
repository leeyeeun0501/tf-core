#!/bin/bash
set -euo pipefail

# 1. 빌드 도구와 웹 서버 설치
dnf install -y git java-21-amazon-corretto-devel nodejs22 nodejs22-npm nginx
alternatives --set node /usr/bin/node-22

# 2. PetClinic WAS 다운로드 및 빌드
sudo -u ec2-user bash -lc '
set -euo pipefail
cd /home/ec2-user
git clone --depth 1 https://github.com/kdt-6-aws-3/middle-project-was.git petclinic-was
cd petclinic-was
chmod +x ./gradlew
./gradlew --no-daemon clean bootJar
'

install -d -m 755 /opt/petclinic
install -m 644 /home/ec2-user/petclinic-was/build/libs/spring-petclinic-*.jar /opt/petclinic/petclinic.jar

# 3. PetClinic WEB 다운로드 및 빌드
sudo -u ec2-user bash -lc '
set -euo pipefail
cd /home/ec2-user
git clone --depth 1 https://github.com/kdt-6-aws-3/middle-project-web.git petclinic-web
cd petclinic-web
npm-22 ci
npm-22 run build
'

install -d -m 755 /var/www/petclinic
cp -a /home/ec2-user/petclinic-web/dist/. /var/www/petclinic/

# 4. WAS를 systemd 서비스로 등록
cat >/etc/systemd/system/petclinic-was.service <<'SERVICE'
[Unit]
Description=PetClinic WAS
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
User=ec2-user
WorkingDirectory=/opt/petclinic
Environment=TZ=Asia/Seoul
ExecStart=/usr/bin/java -Xms256m -Xmx512m -jar /opt/petclinic/petclinic.jar --spring.profiles.active=${profile} --server.address=127.0.0.1 --server.port=${was_port}
Restart=always
RestartSec=5
SuccessExitStatus=143

[Install]
WantedBy=multi-user.target
SERVICE

# 5. Nginx가 WEB을 제공하고 /api/를 WAS로 전달
cat >/etc/nginx/conf.d/petclinic.conf <<'NGINX'
server {
    listen ${server_port};
    server_name _;

    root /var/www/petclinic;
    index index.html;

    location /api/ {
        proxy_pass http://127.0.0.1:${was_port};
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }

    location / {
        try_files $uri $uri/ /index.html;
    }
}
NGINX

nginx -t
systemctl daemon-reload
systemctl enable --now petclinic-was.service
systemctl enable --now nginx.service