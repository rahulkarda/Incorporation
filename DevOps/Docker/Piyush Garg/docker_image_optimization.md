# Docker Image Optimisation - Production-Ready Docker Guide

1. Use minimal base images (Alpine -> smallest, Slim -> medium)
FROM node:18-alpine
Smaller → faster pull → fewer vulnerabilities

2. Multi-stage builds
FROM node:18 AS build
...
FROM node:18-alpine
COPY --from=build /app/dist /app

Keep only runtime artifacts

3. Leverage layer caching
COPY package*.json ./
RUN npm install
COPY . .

4. Use .dockerignore
node_modules
.git
.env
logs

5. Combine RUN commands
RUN apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*

6. Avoid root user
RUN adduser appuser
USER appuser

7. Pin versions
FROM node:18.20-alpine

8. Reduce layers
Bad:
RUN npm install
RUN npm build

Good:
RUN npm install && npm run build

9. Use healthcheck
HEALTHCHECK CMD curl -f http://localhost:3000 || exit 1

10. Remove build deps
apk del build-deps