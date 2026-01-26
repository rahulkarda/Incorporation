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
or defined inside Dockerfile and docker-compose.yml

This improves security and portability

### Docker Environment Variables
docker exec <container-id> env

Shows: Environment variables inside container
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

## Docker CMD vs Entrypoint
CMD defines default arguments for a container and can be overridden at runtime
ENTRYPOINT defines the main executable and is harder to override

Best practice is to use ENTRYPOINT for application execution and CMD for default parameters

### CMD (Default Command)
Dockerfile:
FROM ubuntu
CMD sleep 5

Valid formats:
CMD command param1
CMD ["command", "param1"]

Correct:
CMD ["sleep", "5"]

Wrong:
CMD ["sleep 5"]

Behavior of CMD
Run:
docker run ubuntu-sleeper
→ Runs: sleep 5

Override at runtime:
docker run ubuntu-sleeper sleep 10

→ Runs: sleep 10

CMD can be overridden

### ENTRYPOINT (Fixed Command)
Dockerfile:
FROM ubuntu
ENTRYPOINT ["sleep"]

Behavior of ENTRYPOINT

Run:
docker run ubuntu-sleeper 10

→ Runs: sleep 10

Arguments are appended
Command is NOT replaced

ENTRYPOINT cannot be overridden easily

### --entrypoint (Override ENTRYPOINT)
Used to override ENTRYPOINT at runtime

Example Dockerfile
FROM ubuntu
ENTRYPOINT ["sleep"]
CMD ["5"]

Default run:
docker run ubuntu-sleeper
→ sleep 5

Override ENTRYPOINT
docker run --entrypoint bash ubuntu-sleeper
→ Starts bash instead of sleep

### CMD vs ENTRYPOINT
CMD → Default command, overridable
ENTRYPOINT → Fixed command, arguments appended

Combined Usage (Best Practice)
ENTRYPOINT ["sleep"]
CMD ["5"]

Run:
docker run ubuntu-sleeper
→ sleep 5

Run:
docker run ubuntu-sleeper 10
→ sleep 10

## Docker Networking
Docker networking enables container communication

Bridge network is default and used for local containers. 
Host network removes network isolation
Overlay network is used in multi-host environments
None network disables networking

Docker automatically provides DNS-based service discovery inside custom networks.

### Bridge (default)
Command
docker run ubuntu

What happens:
Docker creates a virtual bridge network (docker0)
Containers get private IPs like 172.17.x.x
Containers on the same bridge can talk to each other
External access requires port mapping

#### Key points
Default network if you don’t specify anything
Uses NAT
Container → container communication works
Host → container requires -p

Example
docker run -p 8080:80 nginx

Use case:
Local development
Microservices on a single host

### None
Command
docker run ubuntu --network=none

What happens:
Container has no network interface
No IP address
No internet
No communication with other containers or host

#### Key points
Complete network isolation
Only loopback (localhost) exists

Use case:
Security-critical workloads
Batch jobs that don’t need networking

### Host
Command
docker run ubuntu --network=host

What happens:
Container shares host’s network stack
No separate IP
Uses host ports directly

#### Key points
No port mapping needed
Faster networking (no NAT)
Port conflicts possible
Works only on Linux (limited on Mac/Windows)

Example
If app listens on port 5000, it’s directly available on:
localhost:5000

Use case:
High-performance networking
Monitoring tools
Low-latency applications

### User-Defined Bridge Network
Better isolation than default bridge
Custom subnet
Containers communicate by name
Embedded DNS enabled

docker network create \
--driver bridge \
--subnet 182.18.0.0/16 \
custom-isolated-network

#### List networks
docker network ls

#### Inspect Network / Container
docker inspect <container-name>

Shows:
Network name
Gateway
IP address
MAC address

#### Embedded DNS
Docker provides built-in DNS
DNS server IP: 127.0.0.11
Containers resolve each other by container name

Example
mysql.connect("mysql")
(no IP needed)

## Docker Storage

### Docker Storage (File System)
Docker stores all data inside:
/var/lib/docker
│
├── aufs / overlay2        → Image & container layers
├── containers             → Container metadata & logs
├── image                  → Image metadata
└── volumes                → Persistent data

### Layered Architecture 
Each Dockerfile instruction creates a layer:
Base OS layer (Ubuntu)
apt package changes
pip package changes
Source code
Entrypoint / CMD

### Image Build Layers (Read Only)

Layer 5 ── ENTRYPOINT / CMD
   ↑
Layer 4 ── Application Source Code
   ↑
Layer 3 ── pip package installs
   ↑
Layer 2 ── apt package installs
   ↑
Layer 1 ── Base OS (Ubuntu)

Created when `docker build` is executed

### Container Runtime Layer (Read Write)

Layer 6 ── Container Layer (RW)
   ↑
   └── Created when `docker run` is executed
   └── Stores runtime file changes
   └── Deleted when container is removed

### Complete View

Read Write
──────────
Layer 6 ── Container Layer
──────────

Read Only
──────────
Layer 5 ── ENTRYPOINT
Layer 4 ── Source Code
Layer 3 ── pip packages
Layer 2 ── apt packages
Layer 1 ── Base OS
──────────

### Docker Build Caching 
If a layer does not change, Docker reuses cache
Only layers after the change are rebuilt
Faster builds

Example:
Code change → only source code layer rebuilt

Dependency change → dependency + below layers rebuilt

Container Layer (Runtime)
Added when you run a container

Read–Write layer
Exists only while container is running
Deleted when container is removed

Image Layers → Read Only
Container Layer → Read Write

## Copy-on-Write 
Copy-on-Write is a storage optimization technique used by Docker to save disk space and improve performance

Docker images are built from multiple read-only layers
When a container is created, Docker adds a thin writable layer on top of these image layers

### How it works
Image layers are read-only
Multiple containers can share the same image layers
No data is copied at container startup

### When Copy-on-Write happens
If a container reads a file, it is read directly from the image layer
If a container modifies a file:
Docker copies that file from the image layer
The copy is placed in the container’s writable layer
All changes happen only in the container layer

### Key points
Only the modified files are copied
Original image layers remain unchanged
Each container has its own writable layer
Deleting the container deletes all its changes

## Flow Diagram

Image Layers (Read Only)
┌──────────────────────────────┐
│            app.py            │
│        (Read Only Layer)     │
└──────────────────────────────┘
               │
               │ container starts
               ▼
Container Layer (Read + Write)
┌──────────────────────────────┐
│            app.py            │
│        (Copied on Write)     │
│                              │
│           temp.txt           │
│        (New File Created)    │
└──────────────────────────────┘

### Flow Explanation 
app.py (Image Layer, Read Only)
        ↓ write attempt
app.py (Copied to Container Layer)
        ↓
Changes happen only in Container Layer

## Docker Volumes Concept
Docker volumes are used to persist data generated by containers  
By default container writable data lives inside the container layer which is temporary  
Volumes store data outside the container lifecycle so data survives container restart or removal  

Volumes are managed by Docker and stored inside the Docker host filesystem  

Default location on host  
/var/lib/docker/volumes

### Why Volumes Are Needed
Containers are ephemeral by nature  
If a container is deleted all data inside its writable layer is lost  
Databases like MySQL must store data persistently  
Volumes solve this problem by separating application data from the container  

### Volume Layer

The volume layer is read write  
It exists outside the container  
Multiple containers can attach to the same volume  

## Volume Types 

### Named Volume
Created and managed by Docker  

Command concept  
docker volume create data_volume  

Physical location on host  
/var/lib/docker/volumes/data_volume  

### Bind Mount
Uses an existing host directory  

Example host path  
/data/mysql  

This is directly mounted into the container  

### Read Write Behavior
Image layer : Read only  
Container layer : Read write  
Volume : Read write and persistent  

### What Happens When Container Is Deleted
Container layer is removed  
Image layer remains unchanged  
Volume data remains intact  

When a new container is attached to the same volume existing data is reused 

### Docker Volumes Using --mount 
The --mount flag is the newer and more explicit way to attach storage to containers  
It is recommended over the older -v syntax for clarity and readability  

### Basic --mount Structure
type defines the mount kind  
source defines the volume name or host path  
target defines the container path  

#### Named Volume Using --mount
Command example  
docker run --mount type=volume,source=data_volume,target=/var/lib/mysql mysql  

#### Bind Mount Using --mount
Command example  
docker run --mount type=bind,source=/data/mysql,target=/var/lib/mysql mysql  

## Docker Storage Drivers
Docker storage drivers control how image layers and container writable layers are stored on disk  
They implement the layered filesystem used by Docker  

Only one storage driver is active per Docker host  

### Common Storage Drivers

AUFS  
Legacy layered filesystem  
Rarely used today  

ZFS  
Advanced filesystem with snapshots  
Requires ZFS on host  

BTRFS  
Modern filesystem with snapshot support  
Requires BTRFS filesystem  

Device Mapper  
Block level storage driver  
Older and slower  

Overlay  
Union filesystem using overlayfs  

Overlay2  
Improved overlay driver  
Default and recommended for Linux 

## Docker Compose
Docker Compose is used to run multiple services together such as backend, frontend, and database
Configuration is written in docker-compose.yml
With one command, all services can be started, stopped, and rebuilt
It is widely used in development and testing environments

### Why Docker Compose
Run multiple containers with one command
Manage app dependencies easily
Keep configuration centralized
Ideal for local development and testing

### docker-compose.yml 
Structure:
version
services
networks
volumes

### Basic docker-compose.yml Example
version: "3.8"

services:
  web:
    image: nginx
    ports:
      - "8080:80"

  app:
    image: node:18
    command: npm start

### Common Docker Compose Commands
Start all services
docker compose up

Start services in detached mode
docker compose up -d

Stop and remove containers
docker compose down

List running services
docker compose ps

View logs of services
docker compose logs

Build images
docker compose build

### Docker Run Links
Docker links allow one container to communicate with another container
Links create a relationship between containers using environment variables and host entries

Note:
Links are a legacy feature and are not recommended for new applications
Docker networks are the modern alternative

### Why Links Were Used
Enable container-to-container communication
Avoid using container IP addresses
Provide automatic environment variables

### Basic Syntax
docker run --link <source_container>:<alias> <image>

## docker compose build
docker compose build is used to build or rebuild images defined in docker-compose.yml
It reads the build configuration and creates Docker images before containers are started

### When to Use docker compose build
When Dockerfile changes
When application source code changes
When dependencies change
Before running docker compose up

### Basic Syntax
docker compose build
Builds all services that have a build section

Build Specific Service
docker compose build service_name

### Example docker-compose.yml
services:
  backend:
    build: .
    image: backend-app

  frontend:
    build: ./frontend
    image: frontend-app

build
Path to directory containing Dockerfile

dockerfile
Custom Dockerfile name

args
Build time variables

## Docker Compose Versions
Docker Compose file format evolved over time
Each version adds structure and better dependency handling

### Version 1

No version field
Services are defined at the root level
Uses links for communication

redis:
  image: redis

db:
  image: postgres:9.4

vote:
  image: voting-app
  ports:
    - 5000:80
  links:
    - redis

Characteristics:
Flat structure
Uses links
Limited networking
Legacy format

### Version 2
Introduced version field
Introduced services block
Introduced depends_on

version: "2"
services:
  redis:
    image: redis

  db:
    image: postgres:9.4

  vote:
    image: voting-app
    ports:
      - 5000:80
    depends_on:
      - redis

Characteristics:
Better structure
depends_on replaces links
User-defined networks supported
Still widely used

### Version 3
Optimized for Docker Swarm
Simpler syntax
No links or depends_on for startup control

version: "3"
services:
  redis:
    image: redis

  db:
    image: postgres:9.4

  vote:
    image: voting-app
    ports:
      - 5000:80

Characteristics:
Designed for Swarm
Uses built-in networking
depends_on does not wait for readiness
Most commonly used today

## Docker Registry
A Docker registry stores images
Docker Hub is the public registry
Private registries are used in enterprises for security and compliance
Images are pushed using docker push and pulled using docker pull

### Default Docker Registry
docker.io
Also known as Docker Hub
Used automatically if no registry is specified in the image name

### Image Reference Format
image: docker.io/nginx/nginx

An image reference always follows this structure
<registry>/<user-or-organization>/<image-repository>:<tag>

### Registry
docker.io
Specifies where the image is hosted
Can be public or private

Examples:
docker.io
gcr.io
quay.io
ghcr.io

### User or Organization
nginx
Represents the account or organization owning the image
Helps group and manage related images

### Image Repository
nginx
Actual image name stored inside the registry
Contains multiple versions of the image

### Image Tag
image: docker.io/nginx/nginx:latest
Tag identifies a specific image version
If omitted, latest is used by default

### Example Non Docker Hub Registry
gcr.io/kubernetes-e2e-test-images/dnsutils

#### Registry
gcr.io

#### Organization
kubernetes-e2e-test-images

#### Image repository
dnsutils

### Public vs Private Registries
Public Registry
Images are publicly accessible

Private Registry
Authentication required
Used in enterprise environments

#### Private Registry Login
docker login registry_url

## Deploy Private Docker Registry
A private Docker registry allows you to store and manage Docker images locally
Useful for enterprise, air-gapped, or internal environments

### Step 1 Run a Private Registry
docker run -d -p 5000:5000 --name registry registry:2

Runs a Docker Registry container
Exposes registry on port 5000
Uses official registry image version 2

### Step 2 Tag Image for Private Registry
docker image tag my-image localhost:5000/my-image

Tags local image with registry address
Required before pushing to a private registry

### Step 3 Push Image to Private Registry
docker push localhost:5000/my-image

Uploads image to the private registry running on localhost

### Step 4 Pull Image from Private Registry
docker pull localhost:5000/my-image

Pulls image from the local private registry

### Pull from Remote Private Registry
docker pull 192.168.56.100:5000/my-image

Pulls image from a private registry hosted on another machine
Registry must be reachable over the network

### Important Notes
Port 5000 is the default Docker registry port
For production use
Enable authentication
Use TLS certificates
Avoid insecure registries

## Docker Engine
Docker Engine is the core runtime that manages containers
It follows a client–server architecture
It consists of:
Docker Daemon for container lifecycle  
REST API for communication  
Docker CLI for user interaction  
All Docker operations go through Docker Engine

### Docker Engine Architecture
Docker Engine consists of two main parts
Docker Daemon
Docker REST API

#### Docker Daemon
Runs in the background
Manages images, containers, networks, and volumes
Performs all heavy operations

#### Docker REST API
Exposes Docker functionality over HTTP
Used by Docker CLI and other tools
Acts as the communication layer

#### Docker CLI
Used by users to interact with Docker
Does not run containers directly
Sends commands to Docker Engine via REST API

#### Architecture Flow
Docker CLI  --->  Docker REST API  --->  Docker Daemon

### Local Docker Communication
Docker CLI talks to Docker Engine on the same machine
Communication happens over Unix socket or TCP

### Remote Docker Engine Access
Docker CLI can control a remote Docker Engine using -H flag
docker -H=remote-docker-engine:2375

Example Remote Command
docker -H=10.123.2.1:2375 run nginx

Docker CLI runs on laptop
Docker Engine runs on remote machine
Container is created on the remote host

Default Docker Engine Port
2375
Used for unsecured TCP communication

2376
Used for secured TLS communication

### Important Security Note
Port 2375 is insecure
Never expose it publicly
Always use TLS in production environments

## Containerization
Containerization isolates applications using Linux kernel features
Main building blocks are namespaces and cgroups

### Namespace
Namespace provides isolation
Each container sees its own view of system resources

Types of Namespaces:
PID
Network
Mount
IPC
UTS
User

All namespaces together create process isolation

#### PID Namespace
Each container has its own process tree
Inside a container, the first process always has PID 1

PID Namespace Example

Host Linux system

PID 1
PID 2
PID 3
PID 4
PID 5
PID 6

Container (child system)

PID 1
PID 2

Container PID 1 maps to a host PID internally
Container cannot see host processes

#### Network Namespace
Each container has its own network stack

Own IP address
Own ports
Own routing table
Own interfaces

Containers are isolated unless connected explicitly

#### Mount Namespace
Each container has its own filesystem view

Mounts inside container do not affect host
Volumes can be shared explicitly

#### IPC Namespace
Isolates inter process communication

Shared memory
Message queues
Semaphores

Prevents containers from talking unintentionally

#### User Namespace
Maps container users to host users
Allows root inside container without root on host

Improves security

### cgroups
cgroups control resource usage
They do not isolate, they limit

What cgroups Control:
CPU
Memory
Disk I O
Network bandwidth

Each container is assigned resource limits

#### cgroups Example
Limit CPU usage
docker run --cpus=0.5 ubuntu

Limit memory usage
docker run --memory=100m ubuntu

## Docker on Windows
Two ways:
Docker Toolbox (Legacy)
Docker Destop for Windows (Recommended)

Docker uses WSL2 or Hyper-V for virtualization
WSL2 is faster and preferred
Docker Desktop integrates Linux containers smoothly with Windows

### Windows Containers
Windows containers allow running applications in isolated environments on Windows OS
They use Windows kernel features instead of Linux namespaces

Types of Windows Containers:
Windows Server Containers
Hyper V Containers

#### Windows Server Containers
Multiple containers share the same Windows kernel

Container   Container   Container
      ↓         ↓         ↓
           Shared Kernel

Lightweight
Fast startup
Lower isolation
Similar to Linux containers

#### Hyper V Isolation Containers
Each container runs with its own kernel inside a lightweight virtual machine

Container + Kernel   Container + Kernel   Container + Kernel
           ↓                ↓                ↓
                    Host Kernel

Strong isolation
Better security
Higher overhead compared to Windows Server containers

#### Base Images
Windows containers require Windows specific base images:
Windows Server Core
Nano Server

##### Windows Server Core
Larger image size
Supports legacy applications
More Windows APIs available

##### Nano Server
Very small image size
Optimized for modern applications
Best for NET Core and microservices

## Docker on Mac
Two ways:
Docker Toolbox (Legacy)
Docker Desktop for Mac (Recommended)

### Docker Desktop
Modern, official solution
Uses native virtualization (HyperKit/Apple Virtualization)
Easier install, better performance
Built-in UI, Kubernetes support
Docker runs inside a lightweight Linux VM
Docker Desktop provides easy management of containers, images, and volumes through both CLI and GUI

## Container Orchestration
Orchestration automates container deployment, scaling, networking, health checks, and recovery
It is essential when running containers in production clusters

## Docker Swarm
Docker Swarm is Docker’s built-in orchestration tool
It supports services, replicas, and load balancing
It is easy to use but has limited ecosystem support compared to Kubernetes

### Docker Swarm basic commands
Initialize swarm            - docker swarm init
Get worker join token       - docker swarm join-token worker
Get manager join token      - docker swarm join-token manager
Join swarm                  - docker swarm join --token <token> <ip>:2377
List nodes                  - docker node ls
Inspect node                - docker node inspect <node>
Create service              - docker service create --name <name> <image>
List services               - docker service ls
Inspect service             - docker service inspect <service>
View service tasks          - docker service ps <service>
Scale service               - docker service scale <service>=<replicas>
Update service image        - docker service update --image <image> <service>
Remove service              - docker service rm <service>
Deploy stack                - docker stack deploy -c docker-compose.yml <stack>
Leave swarm                 - docker swarm leave
Set replicas (scale)        - docker service scale <service>=<number>
Check replicas/tasks        - docker service ps <service>
Replicated service mode    - docker service create --replicas <n> <image>
Create overlay network     - docker network create -d overlay <network>
List networks              - docker network ls
Inspect network            - docker network inspect <network>
Attach service to network  - docker service create --network <network> <image>
Add network to service     - docker service update --network-add <network> <service>
Remove network from service- docker service update --network-rm <network> <service>

## Kubernetes
Kubernetes is the most popular orchestration platform
It manages containers using Pods, Services, Deployments, ConfigMaps, and Secrets
It supports auto-scaling, self-healing, rolling updates, and high availability
Kubernetes is widely used in cloud-native production systems

Core Components:
Pod: Smallest deployable unit
Service: Exposes Pods to network
Deployment: Manages updates and replicas
ReplicaSet: Maintains Pod count
Namespace: Logical isolation

### Control Plane (Master)
The control plane manages the cluster
API Server: Entry point for kubectl and REST calls
Scheduler: Chooses which node runs a Pod
Controller Manager: Maintains desired state
etcd: Stores cluster configuration and state

### Worker Node
Worker nodes run applications
Kubelet: Communicates with control plane
Container Runtime: Runs containers
Kube-proxy: Manages networking

### kubectl
kubectl is the command-line tool used to communicate with the Kubernetes cluster
Common kubectl Commands
kubectl get – List resources (pods, nodes, services)
kubectl describe – Detailed info about a resource
kubectl apply – Create or update resources from YAML
kubectl run - Quickly create a Pod or Deployment from an image
kubectl delete – Remove resources
kubectl logs – View container logs
kubectl exec – Run command inside a pod
kubectl scale – Scale replicas
kubectl rollout – Manage deployments (status, undo)

## Conclusion
Docker simplifies application delivery by standardizing environments
Combined with Kubernetes, it enables scalable, reliable, and cloud-native system architectures
