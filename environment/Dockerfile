FROM node:20-alpine3.19

WORKDIR /app

RUN npm cache clean --force && \
    npm install -g npm@latest && \
    addgroup -g 1001 -S nodejs && \
    adduser -S nodejs -u 1001

COPY --chown=nodejs:nodejs . /app

RUN npm init -y && npm install express@4.18.2 && \
    npm audit fix

USER nodejs

EXPOSE 8080
CMD ["node", "app.js"]