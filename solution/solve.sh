#!/bin/bash
# solve.sh

export APP_SECRET=secret123

# Disable Nginx cache
sed -i '' 's/proxy_cache my_cache;/#proxy_cache my_cache;/g' environment/nginx.conf
sed -i '' 's/proxy_cache_valid 200 60s;/#proxy_cache_valid 200 60s;/g' environment/nginx.conf

# Rebuild and redeploy
docker-compose build
docker-compose up -d

# Check /health
STATUS=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:8080/health)

if [ "$STATUS" -eq 200 ]; then
    echo '{"status":"healthy"}' > result.json
else
    echo '{"status":"failed"}' > result.json
    exit 1
fi