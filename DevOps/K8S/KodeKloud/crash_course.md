# Kubernetes Crash Course: Learn the Basics and Build a Microservice Application

## What are Containers?
A container is a lightweight, standalone, executable package that includes:
Application code
Runtime
Libraries & dependencies
It runs consistently across any environment

Analogy: Like a shipping container — same size, holds goods, can move anywhere without changing contents

## Link Between Docker and Kubernetes
Docker: Builds and runs containers
Kubernetes (K8s): Orchestrates containers at scale — manages deployment, scaling, networking, and health

Flow:
Developer → Docker builds container → Kubernetes deploys & manages many containers

## What is Kubernetes
Kubernetes is an open-source container orchestration platform

It helps you:
Deploy containers automatically
Scale them up/down
Manage failures & restarts
Load balance traffic

## Problem Without Kubernetes
Imagine running hundreds of containers across multiple servers:
Manually starting/stopping containers → error-prone
Scaling up/down → slow and complicated
Containers crash → no automatic recovery
Load balancing traffic → manual setup
Deployment across multiple machines → difficult
Managing this manually doesn’t scale for modern applications

## Why Kubernetes is Needed
K8s solves all these problems by orchestrating containers automatically
| Need                 | How K8s solves it                                             |
| -------------------- | ------------------------------------------------------------- |
| Automated Deployment | `kubectl apply -f` automatically deploys apps                 |
| Scaling              | Pods can scale up/down based on load                          |
| Self-healing         | Restarts containers if they fail, replaces nodes if unhealthy |
| Load Balancing       | Distributes traffic automatically across pods                 |
| Rolling Updates      | Updates apps without downtime                                 |
| Resource Efficiency  | Packs multiple containers on same nodes efficiently           |
| Multi-cloud / Hybrid | Runs across on-prem, AWS, GCP, Azure                          |

## Kubernetes Architecture / Components
Master Components (Control Plane)
| Component                | Purpose                                   |
| ------------------------ | ----------------------------------------- |
| kube-apiserver           | Entry point for all REST commands         |
| etcd                     | Stores cluster state/configuration        |
| kube-scheduler           | Assigns pods to nodes                     |
| kube-controller-manager  | Maintains desired state (replicas, nodes) |
| cloud-controller-manager | Integrates with cloud provider            |

Node Components (Worker Nodes)
| Component         | Purpose                                           |
| ----------------- | ------------------------------------------------- |
| kubelet           | Ensures containers are running in pods            |
| kube-proxy        | Network routing / load balancing                  |
| container runtime | Runs containers (containerd, not Docker directly) |

## containerd vs Docker
Docker = Container runtime + extra CLI & tools
K8s → does NOT use Docker directly anymore

containerd = lightweight runtime used by K8s to run containers
Analogy: Docker is like a full-featured car; containerd is just the engine

## Kubectl
kubectl = CLI to interact with Kubernetes cluster

Examples:
kubectl version        # list the version
kubectl get nodes      # list all nodes
kubectl get pods       # list running pods
kubectl apply -f pod.yaml  # deploy resource
kubectl describe pod <pod-name>  # view details
kubectl logs <pod-name>        # check logs

## Kubernetes Pods
Smallest deployable unit in Kubernetes

Contains: One or more containers that share:
Network (IP, ports)
Storage (volumes)
Lifecycle

Purpose: Run your application containers together in a single unit

Example:
apiVersion: v1
kind: Pod
metadata:
  name: my-pod
spec:
  containers:
  - name: app
    image: nginx

## ReplicaSets
Ensures a specified number of pod replicas are running

Purpose: Automatically creates or deletes pods to maintain desired count
Use case: If a pod crashes, ReplicaSet replaces it

Example:
apiVersion: apps/v1
kind: ReplicaSet
metadata:
  name: my-replicaset
spec:
  replicas: 3
  selector:
    matchLabels:
      app: nginx
  template:
    metadata:
      labels:
        app: nginx
    spec:
      containers:
      - name: nginx
        image: nginx

## Deployment
Definition: Declarative management of Pods and ReplicaSets

Purpose:
Create/update/delete pods easily
Supports rolling updates and rollback
Automatically manages ReplicaSets

Use case: You want to deploy a new version of your app without downtime

Example:
apiVersion: apps/v1
kind: Deployment
metadata:
  name: nginx-deployment
spec:
  replicas: 3
  selector:
    matchLabels:
      app: nginx
  template:
    metadata:
      labels:
        app: nginx
    spec:
      containers:
      - name: nginx
        image: nginx:1.23

## Services
Abstraction to expose Pods internally or externally

Purpose:
Provides stable IP and DNS name
Enables communication between pods
Load balances traffic among pods

Example:
apiVersion: v1
kind: Service
metadata:
  name: my-service
spec:
  selector:
    app: nginx
  ports:
    - protocol: TCP
      port: 80
      targetPort: 80
  type: ClusterIP

## Services - NodePort
Type of Service that exposes pods on a static port on each node

Purpose: Allows external access to your application

Use case: Testing or exposing app without Ingress

Example:
apiVersion: v1
kind: Service
metadata:
  name: my-nodeport-service
spec:
  type: NodePort
  selector:
    app: nginx
  ports:
    - port: 80
      targetPort: 80
      nodePort: 30007

Now your app is accessible via NodeIP:30007

## kubectl commands
| Command                                                          | Purpose                           |
| ---------------------------------------------------------------- | --------------------------------- |
| `kubectl run <name> --image=<image>`                             | Create pod (quick run)            |
| `kubectl create deployment <name> --image=<image>`               | Create deployment                 |
| `kubectl get pods`                                               | List pods                         |
| `kubectl get deployments`                                        | List deployments                  |
| `kubectl get svc`                                                | List services                     |
| `kubectl describe pod <pod-name>`                                | Pod details                       |
| `kubectl logs <pod-name>`                                        | View pod logs                     |
| `kubectl exec -it <pod-name> -- /bin/bash`                       | Access pod shell                  |
| `kubectl apply -f <file.yaml>`                                   | Create/update resources from YAML |
| `kubectl delete -f <file.yaml>`                                  | Delete resources                  |
| `kubectl scale deployment <name> --replicas=<n>`                 | Scale deployment                  |
| `kubectl set image deployment/<name> <container>=<image>`        | Update image                      |
| `kubectl rollout undo deployment/<name>`                         | Rollback deployment               |
| `kubectl expose deployment <name> --type=NodePort --port=<port>` | Expose service                    |
| `kubectl get ns`                                                 | List namespaces                   |
| `kubectl create ns <name>`                                       | Create namespace                  |

## Imperative vs Declarative

### Imperative
Need to tell Kubernetes exactly what to do step by step

Example:
kubectl run my-pod --image=nginx
kubectl scale pod my-pod --replicas=3
kubectl delete pod my-pod

Pros: Quick, easy for small tasks
Cons: Hard to track & reproduce, not ideal for versioning

### Declarative
Declare the desired state in a file (YAML/JSON), and Kubernetes makes it true automatically

Example: deployment.yaml

apiVersion: apps/v1
kind: Deployment
metadata:
  name: nginx-deployment
spec:
  replicas: 3
  selector:
    matchLabels:
      app: nginx
  template:
    metadata:
      labels:
        app: nginx
    spec:
      containers:
      - name: nginx
        image: nginx:1.23

Apply it:
kubectl apply -f deployment.yaml

Pros: Version-controlled, reproducible, scalable
Cons: Slightly more setup initially

## Required Fields in Declarative YAML

1. apiVersion
Specifies the version of the Kubernetes API to use
Example: apps/v1, v1

2. kind
Specifies type of resource (Pod, Deployment, Service, etc.)
Example: Deployment, Pod, Service

3. metadata
Basic information about the resource

Required subfields:
name → unique name of the resource
Optional: namespace, labels, annotations

4. spec
Describes the desired state of the resource

For example:
Pod → containers, images
Deployment → replicas, template
Service → ports, selector


### Minimal Example (Deployment)
apiVersion: apps/v1
kind: Deployment
metadata:
  name: nginx-deployment
spec:
  replicas: 2
  selector:
    matchLabels:
      app: nginx
  template:
    metadata:
      labels:
        app: nginx
    spec:
      containers:
      - name: nginx
        image: nginx:1.23

## What is Minikube
Minikube is a tool that runs a complete Kubernetes cluster on your local machine

It creates:
A single-node Kubernetes cluster
Runs inside VM / Docker

Includes all core components:
API Server
etcd
Scheduler
Controller Manager
Kubelet

Basically: “Kubernetes on your laptop"

## Kubernetes Resource Hierarchy
Node
 └── Pod
       └── Container(s)

1. Node
A physical or virtual machine
Provides CPU, memory, network for pods
Runs kubelet, container runtime (containerd), and kube-proxy

2. Pod
Smallest deployable unit in Kubernetes
Can contain one or more containers
Shares:
Network (IP & ports)
Storage volumes
Lifecycle

3. Containers
Run the actual application code
Inside the Pod
Use the Pod’s shared network and storage

## Kubernetes Deployment Architecture

### Deployment
Deployment is the top-level controller used to manage application lifecycle

It provides features like:
Rolling updates
Rollbacks
Scaling replicas
Pausing and resuming deployments

Deployment never manages Pods directly. It works through ReplicaSet

### ReplicaSet
ReplicaSet ensures the desired number of Pods are always running

Responsibilities:
Maintains pod count
Recreates pods if deleted or crashed
Works under Deployment control
If replicas = 5, ReplicaSet always keeps 5 pods alive

### Pods
Pod is the smallest deployable unit in Kubernetes

Each Pod:
Has one IP address
Contains one or more containers
Shares network and storage among its containers
Pods are created and managed by ReplicaSet, not manually in production

### Relationship Flow
Deployment
   ↓
ReplicaSet
   ↓
Pods
   ↓
Containers

#### Why this design
Deployment handles strategy
ReplicaSet handles quantity
Pod runs application

This separation allows:
Zero downtime updates
Easy rollback
Auto healing
Smooth scaling

## kubectl get all
kubectl get all displays most common Kubernetes resources in the current namespace.

Command
kubectl get all

It shows
Pods
Services
Deployments
ReplicaSets
StatefulSets
DaemonSets
Jobs

## Kubernetes Services
A Service in Kubernetes provides a stable network endpoint to access Pods
Pods have dynamic IPs, but Services give a fixed IP and DNS name

### Why Service is needed
Pod IP changes when Pod restarts
Clients cannot track Pod IPs
Service acts as a load balancer in front of Pods

### Flow (as in diagram)
Users
→ Service (web-service)
→ Application Pod (10.244.0.2)
→ Redis Service (redis-db)
→ Redis Pod (10.244.0.11)

Users never talk directly to Pods, they talk to Services

### How Service works
Service uses labels & selectors to find matching Pods
Service → selects Pods → forwards traffic


## Types of Kubernetes Services
| Type         | Use                                   |
| ------------ | ------------------------------------- |
| ClusterIP    | Internal communication inside cluster |
| NodePort     | Expose app using NodeIP:Port          |
| LoadBalancer | Cloud load balancer exposure          |
| ExternalName | Map to external DNS                   |

### Example Service YAML
apiVersion: v1
kind: Service
metadata:
  name: web-service
spec:
  selector:
    app: web
  ports:
    - port: 80
      targetPort: 8080
  type: ClusterIP

#### port vs targetPort in Kubernetes Service
| Field      | Meaning                             |
| ---------- | ----------------------------------- |
| port       | Service port exposed inside cluster |
| targetPort | Container port inside the Pod       |

#### Flow
Client → Service:port → Pod:targetPort

### NodePort Service
NodePort exposes a Service on a fixed port of every Node in the cluster

How it works
User → NodeIP:NodePort → Service:port → Pod:targetPort

#### Port ranges
NodePort range
30000 – 32767

#### Example
apiVersion: v1
kind: Service
metadata:
  name: web-nodeport
spec:
  type: NodePort
  selector:
    app: web
  ports:
    - port: 80
      targetPort: 8080
      nodePort: 30007

## Kubernetes NodePort Service with Load Balancing
Architecture Flow
Users
 → NodeIP:30008 (NodePort)
 → Service port 80
 → Multiple Pods on port 80

### Components 
1. NodePort
External access port: 30008
Accessible from outside the cluster

2. Service
Name: web-service
Service port: 80

Selects pods using labels

3. Pods
Pod IP	Port
10.244.0.4	80
10.244.0.2	80
10.244.0.3	80

All pods have same label: name: redis-pod

### Load Balancing
Service distributes traffic using:
Algorithm: Random
SessionAffinity: Yes

Meaning:
Random pod selection
Same client can stick to same pod

### Networking Flow
Client
 → NodeIP:30008
 → Service:80
 → Pod:80

### Why this is useful
High availability
Horizontal scaling
Automatic load balancing
Pod failure does not affect service

### Example YAML
apiVersion: v1
kind: Service
metadata:
  name: web-service
spec:
  type: NodePort
  selector:
    name: redis-pod
  ports:
    - port: 80
      targetPort: 80
      nodePort: 30008

## Microservice Voting Application
This is a simple microservices-based application deployed using Docker containers

### Architecture
| Service      | Tech       |
| ------------ | ---------- |
| voting-app   | Python     |
| result-app   | Node.js    |
| in-memory DB | Redis      |
| db           | PostgreSQL |
| worker       | .NET       |

Application Flow:
User → Voting App → Redis
Redis → Worker → PostgreSQL
PostgreSQL → Result App → User

### Docker Run Commands
docker run -d --name=redis redis
docker run -d --name=db postgres:9.4
docker run -d --name=vote -p 5000:80 voting-app
docker run -d --name=result -p 5001:80 result-app
docker run -d --name=worker worker

### Command Explanation
| Flag         | Meaning            |
| ------------ | ------------------ |
| -d           | Run in background  |
| --name       | Container name     |
| -p           | Port mapping       |
| redis        | Image name         |
| postgres:9.4 | Image with version |

## Docker run --link
The --link option allows one container to communicate with another container using a hostname
It creates a private connection between containers

Example Commands
docker run -d --name=redis redis
docker run -d --name=db postgres:9.4
docker run -d --name=vote -p 5000:80 --link redis:redis voting-app
docker run -d --name=result -p 5001:80 --link db:db result-app
docker run -d --name=worker --link db:db --link redis:redis worker

### What --link means
--link source:alias

Example:
--link redis:redis

Means:
Container can access redis container
Using hostname redis

### How containers connect
Inside voting-app:
connectToRedis("redis");
connectToDB("db");

### Docker resolves:
redis → Redis container IP
db → PostgreSQL container IP

### Why it works
Docker automatically:
Adds entries in /etc/hosts
Injects environment variables
Enables container name resolution

## ClusterIP in Kubernetes
ClusterIP is the default Kubernetes Service type that exposes an application only inside the cluster

### What it means
ClusterIP gives your service:
A virtual IP address
Accessible only by Pods inside the cluster
Not accessible from browser or outside world

### Example
apiVersion: v1
kind: Service
metadata:
  name: my-app
spec:
  type: ClusterIP
  selector:
    app: my-app
  ports:
    - port: 80
      targetPort: 8080

Traffic flow
Pod → Service (ClusterIP:80) → Pod (8080)

### Simple analogy
ClusterIP = Internal office phone number
NodePort = Public office reception number
LoadBalancer = Company website number

### When to use
Microservice to microservice communication
Backend services
Databases
Internal APIs

## Web App Service Options

### Using ClusterIP
Use when web app is behind Ingress / API Gateway

Flow
User → Ingress → ClusterIP → Pod

Production recommended
Secure
Scalable

### Using NodePort
Use when no Ingress / cloud LB available

Flow
User → NodeIP:NodePort → Pod

Works for demos
Not production friendly
Fixed port range

## Most Used Kubernetes apiVersions
apps/v1 → all controllers
v1 → core objects

| Resource                | apiVersion           |
| ----------------------- | -------------------- |
| Pod                     | v1                   |
| Service                 | v1                   |
| ConfigMap               | v1                   |
| Secret                  | v1                   |
| Namespace               | v1                   |
| Deployment              | apps/v1              |
| ReplicaSet              | apps/v1              |
| StatefulSet             | apps/v1              |
| DaemonSet               | apps/v1              |
| Ingress                 | networking.k8s.io/v1 |
| Job                     | batch/v1             |
| CronJob                 | batch/v1             |
| HorizontalPodAutoscaler | autoscaling/v2       |

## Kubernetes Cluster Responsibilities

### Setup
Creating the cluster, installing Kubernetes, connecting nodes, configuring kubelet, container runtime, and networking plugin

### Design
Planning architecture
Single vs multi node
HA control plane
Namespace strategy
Resource limits
Security model

### Networking
Pod to pod communication
Service discovery
ClusterIP NodePort LoadBalancer
Ingress routing
Network policies

### Storage
PersistentVolume
PersistentVolumeClaim
StorageClass
Used for databases and stateful apps

### Auto Scaling
HPA scales pods
VPA scales pod resources
Cluster Autoscaler scales nodes

### Monitoring
Track CPU memory disk network
Tools like Prometheus Grafana Metrics Server

### Backups
Etcd backups
Persistent volume backups
Namespace and resource backups

### Upgrades
Kubernetes version upgrades
Node upgrades
Zero downtime rolling upgrades

### Troubleshooting
kubectl logs
kubectl describe
kubectl exec
kubectl get events

## Minikube Architecture (Docker Driver – Kubernetes in Container)

### Architecture Overview
Your Mac
 └─ Docker
    └─ Minikube container (kicbase)
       └─ Kubernetes
          └─ Pods

1. Docker
Provides the runtime environment
Hosts the Minikube node as a container

2. Minikube (kicbase)
Single-node Kubernetes cluster
Uses kicbase image
Runs Kubernetes inside Docker
Acts as both control plane + worker node

3. Kubernetes Control Plane
API Server → entry point for kubectl
etcd → cluster state storage
Scheduler → assigns Pods to nodes
Controller Manager → ensures desired state

4. Pods
Smallest deployable unit
Run inside the Minikube node container
Managed by Deployments / ReplicaSets

## Kubernetes Setup Options
You can run Kubernetes on:
1. Local machine
Minikube
MicroK8s
Kubeadm

2. Cloud
Google Cloud Platform
AWS
Azure

### What is Minikube
Minikube runs a single-node Kubernetes cluster on your laptop for learning and testing
It creates a virtual machine and installs Kubernetes inside it

#### Why Virtualization is Required
Minikube runs Kubernetes inside a VM (Virtual Machine)
So hardware virtualization must be enabled on your system

Without virtualization → Minikube will not start

##### Check Virtualization on Mac
Run:
sysctl kern.hv_support

Output:
kern.hv_support: 1

| Value | Meaning                 |
| ----- | ----------------------- |
| 1     | Virtualization enabled  |
| 0     | Virtualization disabled |

## kubectl
kubectl is the CLI tool to talk to Kubernetes cluster

Example:
kubectl get nodes
kubectl get pods
kubectl apply -f app.yaml

Flow
User → kubectl → kube-api-server → Kubernetes cluster → Pods → Containers

#### Why Minikube is used
Learning Kubernetes
Local testing
No cloud cost
Fast setup

## Deployment Strategy
Kubernetes:
Rolling update → built-in (Deployment strategy)

## Autoscaling Strategy
HPA → scale pods
VPA → scale pod resources
CA → scale nodes

HPA = most used
CA = infra level
VPA = special cases

Real-world setup:
HPA + Cluster Autoscaler = standard production combo
VPA used for databases / ML workloads
