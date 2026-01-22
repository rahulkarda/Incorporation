# Learn Docker in 2 Hours - A Full Tutoria

## How to Learn Docker
Learning Docker is best done in stages. First understand virtualization vs containerization. Then practice running containers, building images, writing Dockerfiles, and finally managing multi-container applications with Docker Compose and Kubernetes. Hands-on practice is essential because Docker is more operational than theoretical

## The Matrix from Hell
In software dependencies, “The Matrix from Hell” means a dependency structure so complex and tangled that no one can safely change anything without breaking something else.
It is a nightmare version of a dependency graph
Issues with:
Compatibility/Dependency
Long Setup time
Different Dev/Test/Prod environments

What it looks like
Instead of clean layers:
UI → Service → Repository → Database

You get:
UI ↔ Service ↔ Util ↔ Core
 ↑        ↓        ↑
API ← Config ← Helper

Everything depends on everything
This is the dependency matrix from hell

## What is a Container
A container is a lightweight, portable, and isolated runtime environment that packages an application along with its dependencies, libraries, configuration, and runtime
It shares the host operating system kernel, CPU, memory, storage layers, and system call interface
It helps with isolating processes, file systems, networks, and users using kernel features like namespaces and cgroups, ensuring consistent execution across different environments

## Containers before Docker
Containers existed before Docker in the form of Linux technologies like LXC, cgroups, and namespaces
Early Docker used LXC internally, but modern Docker uses OCI-compliant runtimes like runc
Docker did not invent containers; it made them simple, portable, and developer-friendly

## What is Docker
Docker is an open-source containerization platform that allows developers to package applications with all dependencies into lightweight containers. Unlike virtual machines, containers share the host OS kernel, making them faster, smaller, and more efficient. Docker ensures consistency across development, testing, and production environments

## How to Install Docker
Docker is installed as Docker Desktop on Windows and Mac. It includes Docker Engine, CLI, and GUI 
On Linux, Docker Engine is installed directly using package managers like apt or yum. After installation, the Docker daemon runs in the background and manages containers

## Can Docker containers run on any OS?
Docker containers must match the host kernel type
Containers share the host OS kernel, so:
Linux containers → need Linux kernel
Windows containers → need Windows kernel

### On Linux
Linux host can run any Linux-flavor container:
Ubuntu image
Alpine image
Debian image
CentOS image
All work because they all use the Linux kernel

## On Windows
Windows has two modes:

1. Windows Containers
Use Windows kernel
Run Windows images only

2. Linux Containers on Windows
Docker uses WSL2 or Hyper-V VM
Inside VM → Linux kernel
Linux containers run there

So Linux containers do NOT run directly on Windows kernel

## On macOS
macOS does not have Linux kernel

So:
Docker runs a lightweight Linux VM
Inside that VM → Linux kernel → Linux containers run

Containers are portable across distributions but not across kernels

## Containers vs Virtual Machines
Architecture:

### Virtual Machine
App
Guest OS
Hypervisor
Host OS
Hardware


### Container
App
Libraries & Runtime
Container Engine
Host OS Kernel
Hardware

## Key Differences
| Feature        | Containers              | Virtual Machines              |
| -------------- | ----------------------- | ----------------------------- |
| Kernel         | Share host OS kernel    | Each VM has its own OS kernel |
| Size           | MBs                     | GBs                           |
| Startup        | Seconds or milliseconds | Minutes                       |
| Performance    | Near native             | Slight overhead               |
| Isolation      | Process level           | Hardware level                |
| Resource usage | Low                     | High                          |
| Portability    | High within same kernel | High across OS                |
| Density        | High (many per host)    | Low                           |
| OS requirement | Same kernel family      | Any OS                        |

## Security
VMs provide stronger isolation because each VM has its own OS
Containers are secure but rely on kernel isolation

## Use Cases
Containers:
Microservices
CI/CD pipelines
Cloud native apps
Dev environments

VMs:
Legacy applications\
Strong isolation requirements
Different OS needs
Full system simulation

### When to Use What
Use containers when:
You need fast deployment
High scalability
Efficient resource usage

Use VMs when:
You need different OS kernels
Strong isolation
Full OS control

## Containers & VM
In modern cloud systems, containers usually run inside virtual machines to combine VM-level isolation with container-level efficienc
VM gives hardware isolation
Container gives application isolation

Together they give production stability

Example
AWS EKS:
EC2 VM → Linux OS → containerd → containers

## Docker Image vs Docker Container

### Docker Image
A Docker image is a read-only blueprint that contains:
Application code
Runtime environment
Libraries
Dependencies
Configuration
Startup instructions

It is not running
Think of it as a class or template

### Docker Container
A Docker container is a running instance of an image

It has:
A writable layer
A running process
Its own isolated environment

Think of it as an object created from a class

Example:
Image
docker pull nginx
Here, nginx is an image

Container
docker run -d -p 80:80 nginx
This creates and runs a container from the nginx image

Multiple Containers from One Image
docker run nginx
docker run nginx
docker run nginx

You now have 3 different containers, all created from the same image

## Docker Hello World
docker run hello-world

Hello from Docker!
This message shows that your installation appears to be working correctly.

To generate this message, Docker took the following steps:
 1. The Docker client contacted the Docker daemon.
 2. The Docker daemon pulled the "hello-world" image from the Docker Hub.
    (arm64v8)
 3. The Docker daemon created a new container from that image which runs the
    executable that produces the output you are currently reading.
 4. The Docker daemon streamed that output to the Docker client, which sent it
    to your terminal.

## Introduction to Docker Commands
Docker commands are used to manage images and containers.

docker run creates and starts a container  
docker ps lists running containers  
docker ps -a lists all containers  
docker stop stops a container  
docker rm removes a container  
docker images lists images  
docker rmi removes a image
docker pull downloads images  
docker build builds an image from Dockerfile  
docker exec runs a command inside a running container  

These commands form the foundation of Docker usage

## Base Image
A base image is the starting layer of a Docker image
It contains only the operating system user-space (filesystem, basic binaries, package manager) and no application logic

Examples of base images
ubuntu
debian
alpine

These images are designed to be extended, not run as standalone applications

### Why docker run ubuntu Stops
When you run:
docker run ubuntu

Docker does the following:
Creates a container from the ubuntu image
Runs the image’s default command
For ubuntu, the default command is:
/bin/bash

Since the container is not started in interactive mode, bash:
Has no terminal to attach to
Exits immediately
As soon as the main process exits, the container stops

### Key Rule in Docker
A container runs only as long as its main process is running
If that process ends, the container exits

### Why This Is Expected Behavior
Base images do not contain long-running processes
No server, no daemon, no application loop

They rely on you to define:
What command should run
How long it should run

### Correct Way to Use a Base Image
Interactive usage
docker run -it ubuntu

Extend it using Dockerfile
FROM ubuntu
RUN apt update && apt install -y curl
CMD ["bash"]

## Docker Run – Attach and Detach Mode

### Attached Mode (Default)
docker run kodekloud/simple-webapp

What happens:
Terminal is attached to container output
You see logs directly
CTRL + C stops the container
Container stops when you exit
This is called attached mode

You are connected to the container’s STDOUT and STDIN

### Detached Mode
docker run -d kodekloud/simple-webapp

What happens:
Container runs in background
Terminal is free
Docker prints container ID
Application keeps running

This is called detached mode

Attaching Back to a Running Container
docker attach <container-id>

Example:
docker attach a043d
Just starting few characters of container id is enough

Now you are connected again to the running container logs and input

## Docker Images
Images are immutable templates used to create containers. They are built in layers, which improves caching and reduces build time. Images are created using Dockerfiles that define base image, dependencies, and startup commands. Images can be versioned using tags

## docker run Options and Related Commands

### docker run Flags 
1. -t → TTY (Terminal)
docker run -t ubuntu

Allocates a terminal interface
Gives proper formatting like a real shell

2. -i → Interactive STDIN
docker run -i ubuntu

Keeps standard input open
Container won’t exit immediately

3. -it → Interactive Terminal (Most Used)
docker run -it ubuntu bash

This is:
-i → keep input open
-t → allocate terminal

Result → You get a working shell inside container

### Essential Docker Commands: Run, Ports, Volumes, Inspect & Logs

#### Docker Run - Port Mapping
docker run -p 8080:80 nginx
Format: hostPort:containerPort

Meaning:
Access app on host port 8080
Container app runs on port 80
Use: Expose container services to host

#### Docker Run - Volume Mapping
docker run -v /host/data:/container/data nginx

Meaning:
Host folder mapped to container folder
Data persists after container stops
Use: For database storage, logs, configs

#### Docker Inspect
docker inspect <container-id>

Shows:
IP address
Mounts & Volumes
Environment variables
Network info
Configs
Use: Debugging container setup

#### Docker Logs
docker logs <container-id>
docker logs -f <container-id>

Shows: Container output logs
Option: -f → follow live logs

## Build a Docker image from a Dockerfile

1. Go to the directory with the Dockerfile
cd path/to/project

Make sure the file name is exactly:
Dockerfile

2. Build the image
docker build -t my-image:1.0 .

Meaning:
docker build → build an image
-t my-image:1.0 → name and tag
. → build context (current directory)

3. Verify the image
docker images

4. Run the image
docker run -it my-image:1.0

## Docker Environment Variables
Environment variables allow dynamic configuration of containers without changing code. They are commonly used for database URLs, API keys, and application modes

They can be passed using:
docker run -e KEY=value image  
or defined inside Dockerfile and docker-compose.yml.

This improves security and portability

### Docker Environment Variables
docker run -e MY_VAR=value <image>
docker exec <container-id> env

Shows/sets: Environment variables inside container
Use: Configure container behavior, debugging

### Inspect Environment Variables
docker inspect <container-id>

Shows:
Env variables under "Config" → "Env"
Use: Check container configuration and environment

### Check OS/Release Info in Container
docker run python:3.6 cat /etc/*release*

Meaning:
Runs a Python 3.6 container temporarily
Prints OS release info (/etc/os-release)
Use: Check container OS, version, distribution

## How to Create Your Own Image
Dockerfile
FROM ubuntu
RUN apt-get update
RUN apt-get install python
RUN pip install flask
RUN pip install flask-mysql
COPY . /opt/source-code
ENTRYPOINT FLASK_APP=/opt/source-code/app.py flask run

### Steps:
OS – Ubuntu (Base image)

Update apt repo
Install dependencies using apt

Install Python dependencies using pip

Copy source code to /opt folder

Run web server using flask command

### Dockerfile Format
INSTRUCTION   ARGUMENT

Example:
FROM ubuntu

Instruction Meaning:
FROM → Start from base OS or image
RUN → Install all dependencies
COPY → Copy source code
ENTRYPOINT → Specify startup command

### Build & Push Image
docker build Dockerfile -t rahul/my-custom-app
docker push mmumshad/my-custom-app

## Docker CMD vs Entrypoint
CMD defines default arguments for a container and can be overridden at runtime
ENTRYPOINT defines the main executable and is harder to override

Best practice is to use ENTRYPOINT for application execution and CMD for default parameters

## Layered Architecture (Docker Image)
Each Dockerfile instruction creates one layer in the image

### Dockerfile:
FROM ubuntu
RUN apt-get update && apt-get -y install python
RUN pip install flask flask-mysql
COPY . /opt/source-code
ENTRYPOINT FLASK_APP=/opt/source-code/app.py flask run

### Image Layers
Layer 1 – Base Ubuntu layer
Layer 2 – Changes in apt packages
Layer 3 – Changes in pip packages
Layer 4 – Source code
Layer 5 – Entrypoint command

### Key Points:
Docker images are built layer by layer
Each instruction = new layer
Layers are cached and reused
Only changed layers are rebuilt
Makes builds faster and efficient

### View Layers
docker history <image-name>

Shows:
Layer size
Command used
Creation time

### Benefit of Layered Architecture
Faster builds
Smaller updates
Better caching
Efficient storage 

## Docker Caching in Build
Docker builds images layer by layer
Each successful layer is stored in cache

### What Happens on Build Failure
If build fails at Layer N:
Layers 1 to N-1 are already cached
Docker will reuse cached layers next build
Only failed layer and below are rebuilt

Example:

Dockerfile:
FROM ubuntu
RUN apt-get update
RUN apt-get install python
RUN pip install flask
COPY . /app

If failure happens at RUN pip install flask:
FROM ubuntu → cached
apt-get update → cached
apt-get install python → cached
pip install flask → rebuilt
COPY → rebuilt

### Why This Is Important
Saves time
Saves bandwidth
Faster CI/CD builds
Efficient debugging

### When Cache Is NOT Used
If Dockerfile line changes
If files copied earlier change
If --no-cache is used

### Disable Cache
docker build --no-cache -t myapp .

## What Can You Containerize?
Web browsers (Chrome, Firefox)
CLI tools (curl, wget, bash)
Backend applications
Frontend applications
Databases
Media apps (Spotify, etc.)

### Key Idea
Anything that can run on an OS can run inside a container

### Why Containerize Everything?
Same environment everywhere
No dependency issues
Easy deployment
Easy scaling
Isolation from host system

## Docker Networking
Docker networking enables container communication.

Bridge network is default and used for local containers.  
Host network removes network isolation.  
Overlay network is used in multi-host environments.  
None network disables networking.

Docker automatically provides DNS-based service discovery inside custom networks.

## Docker Storage
Containers are ephemeral, so Docker provides storage options.

Volumes are managed by Docker and are best for production.  
Bind mounts link host directories to containers.  
Tmpfs stores data in memory.

Volumes allow data persistence even after container deletion.

## Docker Compose
Docker Compose is used to run multiple services together such as backend, frontend, and database. Configuration is written in docker-compose.yml. With one command, all services can be started, stopped, and rebuilt. It is widely used in development and testing environments.

## Docker Registry
A Docker registry stores images. Docker Hub is the public registry. Private registries are used in enterprises for security and compliance. Images are pushed using docker push and pulled using docker pull.

## Docker Engine
Docker Engine is the core runtime that manages containers. It consists of:

Docker Daemon for container lifecycle  
REST API for communication  
Docker CLI for user interaction  

All Docker operations go through Docker Engine.

## Docker on Windows
Docker uses WSL2 or Hyper-V for virtualization. WSL2 is faster and preferred. Docker Desktop integrates Linux containers smoothly with Windows.

## Docker on Mac
Docker runs inside a lightweight Linux VM. Docker Desktop provides easy management of containers, images, and volumes through both CLI and GUI.

## Container Orchestration
Orchestration automates container deployment, scaling, networking, health checks, and recovery. It is essential when running containers in production clusters.

## Docker Swarm
Docker Swarm is Docker’s built-in orchestration tool. It supports services, replicas, and load balancing. It is easy to use but has limited ecosystem support compared to Kubernetes.

## Kubernetes
Kubernetes is the most popular orchestration platform. It manages containers using Pods, Services, Deployments, ConfigMaps, and Secrets. It supports auto-scaling, self-healing, rolling updates, and high availability. Kubernetes is widely used in cloud-native production systems.

## Conclusion
Docker simplifies application delivery by standardizing environments. Combined with Kubernetes, it enables scalable, reliable, and cloud-native system architectures. Mastering Docker is a must for modern DevOps and backend engineers.
