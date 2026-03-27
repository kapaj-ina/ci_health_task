#!/bin/bash

export APP_SECRET=secret123

sed -i '' 's/proxy_cache my_cache;/#proxy_cache my_cache;/g' environment/nginx.conf
sed -i '' 's/proxy_cache_valid 200 60s;/#proxy_cache_valid 200 60s;/g' environment/nginx.conf

docker-compose build
docker-compose up -d

STATUS=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:8080/health)
if [ "$STATUS" -eq 200 ]; then
    echo "Deployment fixed and healthy"
else
    echo "Fix failed"
    exit 1
fi