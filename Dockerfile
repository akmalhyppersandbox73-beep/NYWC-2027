
FROM node:22-alpine

WORKDIR /app

# Install unzip
RUN apk add --no-cache unzip

# Copy game ZIP
COPY NYWC-2027.zip /tmp/app.zip

# Extract game
RUN unzip -q /tmp/app.zip -d /tmp/x

# Copy project files
RUN cp -a /tmp/x/nywc/. /app/

# Install production dependencies
RUN npm ci --omit=dev

ENV PORT=3000
ENV NODE_ENV=production

EXPOSE 3000

CMD ["node", "server/server.js"]
