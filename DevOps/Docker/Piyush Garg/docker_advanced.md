# Docker For Open Source Contributors - Part 2

## BusyBox Docker image 
It provides an extremely lightweight (often under 1 MB), minimal Linux environment by combining many common UNIX utilities into a single executable

## Docker Network Drivers
Docker containers communicate over networks, and Docker provides different network drivers for various use-cases

1. bridge (default)
Containers on same host communicate via a private network
Suitable for single-host apps
docker network create my-bridge --driver bridge

2. host
Container shares host network stack
No isolation, high performance

3. overlay
Connects containers across multiple Docker hosts
Used in Docker Swarm

4. macvlan
Assigns MAC address to container
Container appears as a physical device on the network

5. none
No networking. Container is isolated

## docker network inspect
Purpose: View detailed information about a Docker network

Command
docker network inspect <network_name_or_id>

Example
docker network inspect bridge

## docker network ls
Purpose: List all Docker networks on the host

Command
docker network ls

## docker run -it --network=host
Purpose: Run a container using the host network stack

Command
docker run -it --network=host <image_name>

## Docker Network Drivers – Comparison
| Driver               | Isolation              | Use Case / Benefit                                     | Notes                                                         |
| -------------------- | ---------------------- | ------------------------------------------------------ | ------------------------------------------------------------- |
| **bridge** (default) | Isolated per host      | Single-host apps, container-to-container communication | Containers get private IP; port mapping needed to access host |
| **host**             | No isolation           | High-performance apps, direct host access              | Shares host network; no port mapping needed                   |
| **overlay**          | Isolated across hosts  | Multi-host apps, Docker Swarm, microservices           | Connects containers across multiple Docker hosts              |
| **macvlan**          | Isolated, separate MAC | Integrate container as physical device on network      | Container appears as separate device on LAN                   |
| **none**             | Fully isolated         | For special security or testing scenarios              | No networking for container                                   |

## docker network create
Purpose: Create a custom Docker network for container communication
Command
docker network create --driver <driver_name> <network_name>

Example
docker network create --driver bridge my-bridge

--driver bridge → network type (bridge, host, overlay, macvlan, none)
my-bridge → name of the network

## Run Container on a Custom Network
docker run -it --network=youtube --name tony_stark ubuntu
docker run -it --network=my-bridge --name dr_strange busybox
ping tony_stark 

## Docker Volumes 
Docker volumes are Docker-managed storage used to persist container data even after containers stop or are deleted. They are faster, portable, and ideal for production

docker volume create myvol
docker run -v myvol:/data nginx

Best for: Databases, uploads, logs, shared data between containers

## Docker Volume Mount Command Explained
docker run -it -v /Users/i528952/Desktop/test-folder:/home/xyz busybox

## Efficient caching in Docker 
Docker uses layer caching during image builds to speed up rebuilds

### How Docker cache works
Each instruction in a Dockerfile creates a layer
If a layer doesn’t change → Docker reuses it from cache

Write Dockerfile efficiently

Bad:
COPY . .
RUN npm install


Good:
COPY package.json package-lock.json ./
RUN npm install
COPY . .

Dependency install layer gets cached

### Order matters
Place least-changing commands first
Place frequently-changing code last

## Docker Ignore
.dockerignore tells Docker which files NOT to send to the build context
Works like .gitignore

### Why important?
Faster builds
Smaller images
Better layer caching
Avoid leaking secrets

### Example .dockerignore
node_modules
.git
.gitignore
.env
Dockerfile
dist
logs
*.log

## Docker Multi-Stage Builds 
Multi-stage builds let you use multiple FROM images in one Dockerfile to keep only required artifacts in the final image.

### Why use them?
Smaller image size
Better security
Cleaner production image
Faster deployment

### Example
FROM node:18 AS build
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

FROM nginx:alpine
COPY --from=build /app/dist /usr/share/nginx/html

### What happens?
Stage 1 → builds app
Stage 2 → contains only final output

No build tools in production image

## Docker Buildx 
Advanced Docker build tool with multi-platform support

### Why use:
Build amd64 images on Mac (arm64)
Multi-arch builds in one command
Faster builds with BuildKit

Example:
docker buildx create --use
docker buildx build --platform linux/amd64 -t myapp:1.0 .