FROM node:22-alpine
WORKDIR /app
COPY *.zip /tmp/app.zip
RUN unzip -q /tmp/app.zip -d /tmp/x && cp -a /tmp/x/nywc/. /app/ && npm ci --omit=dev
ENV PORT=3000 NODE_ENV=production
EXPOSE 3000
CMD ["node", "server/server.js"]
