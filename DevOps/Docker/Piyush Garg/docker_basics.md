# Docker In One Shot - Part 1

Multiple environments -> Replicate

## Docker Introduction
Docker is a containerization platform that packages application + dependencies into containers for consistent execution across environments
Solves: "Works on my machine" problem

## Problem Statement
Traditional apps fail due to:
OS differences
Dependency conflicts
Manual setup
Hard scaling

Problems:
1. Multiple Environment Issue: App behaves differently in Dev, QA, Prod due to OS, runtime, and dependency differences
2. Replication Issue: Production setup cannot be exactly reproduced locally
Solution:
Docker provides portable, reproducible environments

## Docker Containers
Lightweight isolated runtime environments
Share host OS kernel
Faster than VMs
Start in milliseconds

docker run -it ubuntu
This command runs an Ubuntu container in interactive terminal mode

### Docker Hub
Docker Hub is a cloud registry to store, share, and download Docker images

Uses:
Pull official images: docker pull nginx
Push your own images: docker push username/image

Key Points:
Public & private repositories
Official images (ubuntu, node, mysql, etc.)
Versioning with tags (node:18)
Acts like GitHub for Docker images

## Docker Installation & Setup
Components:
Docker Desktop (UI + engine for Mac/Windows)
Docker Engine (runs containers)
Docker CLI (commands)

Linux runs Docker Engine directly

## Docker Daemon
dockerd = background service that:
Builds images
Runs containers
Manages networks, volumes

CLI talks to daemon via REST API

## Docker CLI Basics
docker pull
docker run
docker ps
docker stop
docker rm
docker images
docker exec
docker logs

## Image vs Containers
| Image      | Container          |
| ---------- | ------------------ |
| Blueprint  | Running instance   |
| Read-only  | Read-write         |
| Built once | Created many times |

One image can create multiple independent containers, just like one class can create many object
A Docker image is a blueprint
Each container is a running instance of that image

docker run myimage
docker run myimage
docker run myimage

All three containers are created from the same image, but each is isolated

## Docker Container Commands
1. docker container ls or docker ps
Shows only running containers

2. docker container ls -a or docker ps -a
Shows all containers (running + stopped)

3. docker start <container_id_or_name>
Start a stopped container

4. docker stop <container_id_or_name>
Stop a running container

5. docker exec <container_id_or_name> ls
Run a command inside container (non-interactive)

6. docker exec -it <container_id_or_name> /bin/bash
Open interactive terminal inside container

7. docker run -p <host_port>:<container_port> <image_name>
Port Mapping in Docker (-p flag)
Port mapping exposes a container’s internal port to the host machine, allowing external access to the service running inside the container
Example: docker run -p 1025:1025 mailhog/mailhog


## Port Mapping
Maps host port → container port
docker run -p 8080:3000 nodeapp
Host:8080 → Container:3000

## Environment Variables
docker run -e PORT=3000 nodeapp

Used for:
DB credentials
API keys
Config per environment

## Dockerfile
A Dockerfile is a text file that contains instructions to build a Docker image

### Simple Node + Express App
server.js
const express = require("express");
const app = express();

app.get("/", (req, res) => {
  res.send("Hello from Docker!");
});

app.listen(3000, () => console.log("Server running on 3000"));

package.json
{
  "name": "docker-node-app",
  "version": "1.0.0",
  "main": "server.js",
  "dependencies": {
    "express": "^4.18.2"
  }
}

🐳 Dockerfile Example
FROM node:18

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . .

EXPOSE 3000

ENTRYPOINT ["node", "server.js"]

### Dockerfile Instructions Explained
| Command    | Meaning                               |
| ---------- | ------------------------------------- |
| FROM       | Base image                            |
| WORKDIR    | Working directory inside container    |
| COPY       | Copy files into container             |
| RUN        | Execute command during build          |
| EXPOSE     | Inform container port                 |
| ENTRYPOINT | Default command when container starts |

Build Command
docker build -t mynodeapp .

Run Command
docker run -p 3000:3000 mynodeapp

#### ENTRYPOINT Meaning
ENTRYPOINT defines the main executable that always runs when the container starts

Example:
ENTRYPOINT ["node", "server.js"]

## Docker Image Layer Caching
Docker builds images in layers, and reuses unchanged layers to speed up builds

How it Works
Each instruction in a Dockerfile (FROM, COPY, RUN, etc.) creates a layer
Docker caches layers that haven’t changed
During rebuild, Docker reuses cached layers instead of executing them again

## Push Docker Image to Docker Hub (Short)
1. Login:
docker login

2. Tag image:
docker tag mynodeapp username/mynodeapp:latest

3. Push:
docker push username/mynodeapp:latest

## Docker Compose
Docker Compose is a tool to define and run multi-container applications using a single YAML file

### Key Points
Define services, networks, and volumes in docker-compose.yml
Start all containers with one command
Useful for multi-container apps (e.g., Node + DB)

### Example: Node + MongoDB
version: "3"
services:
  app:
    build: .
    ports:
      - "3000:3000"
    depends_on:
      - db
  db:
    image: mongo
    ports:
      - "27017:27017"

### Commands
docker compose up      # Start all services
docker compose down    # Stop and remove containers
docker compose logs    # View logs

### In Docker / Linux terminal:
Ctrl + D - exits container shell
Sends EOF (End Of File) signal

## Docker Registry
A Docker Registry is a place to store and distribute Docker images

### Types
Docker Hub (public)
Private registry (company / self-hosted)
Cloud: AWS ECR, GCR, ACR

### Basic flow
docker login
docker build -t username/app:1.0 .
docker push username/app:1.0
docker pull username/app:1.0

### Why important?
Version control for images
CI/CD integration
Team sharing
Secure access