# What is Kubernetes? | Kubernetes Explained

## Bare Metal Deployment
Applications were deployed directly on physical servers. Each server ran one OS and one app, causing low utilization, slow provisioning, and difficult scaling

## AWS / Cloud-Native Deployment
Cloud providers introduced virtual servers on demand. Infrastructure became programmable, scalable, and cost-efficient with pay-per-use models

## Virtualization Deployment
Hypervisors allowed multiple VMs on one server. Each VM had its own OS, improving isolation but increasing overhead and startup time

## Containerization (Docker, containerd)
Containers package apps with dependencies while sharing the host OS kernel. This made deployments faster, lighter, and highly portable

## Problems with Containerization
Managing many containers manually is difficult — no automatic scaling, failover, load balancing, or service discovery

## Container orchestration 
It is the automatic management of containers across multiple machines
It handles deployment, scaling, healing, and load balancing
Example: Kubernetes, Docker Swarm

## Introduction to Kubernetes
Kubernetes is a container orchestration platform that automates deployment, scaling, healing, and networking of containers

### Why Kubernetes is cloud-agnostic
Open-source standard
Same API on AWS, Azure, GCP, on-prem
YAML manifests remain the same
Supports multiple container runtimes

### Benefit
No vendor lock-in → easy cloud migration

## Kubernetes Architecture
Control Plane handles scheduling, state, and cluster management. Worker nodes run application containers inside Pods

### Kubernetes Components 
Kubernetes has two main parts:
1. Control Plane (Master)
Manages the cluster

API Server – Entry point for all commands
etcd – Stores cluster state (DB)
Scheduler – Decides where Pods run
Controller Manager – Maintains desired state
Cloud Control Manager - Integrates K8S with cloud provider infrastructure like load balancers, nodes, and storage while keeping Kubernetes cloud-agnostic

2. Worker Node
Runs applications

Kubelet – Runs and monitors Pods
Container Runtime – Docker / containerd
Kube-proxy – Networking & load balancing

#### Simple view
Control Plane → Manages
Worker Nodes → Run containers

## Pod in Kubernetes — Short & Clear
A Pod is the smallest deployable unit in Kubernetes
It contains one or more containers that:
Share the same IP
Share storage
Run together on the same node

### Why Pods exist
Containers need:
Networking together
Shared storage
Tight coupling
Pods provide that

Example
apiVersion: v1
kind: Pod
metadata:
  name: my-pod
spec:
  containers:
  - name: app
    image: nginx

## What happens internally
After running:
kubectl apply -f deployment.yaml

### Kubernetes creates
Deployment
   ↓
ReplicaSet
   ↓
Pods
   ↓
Containers

### Hierarchy
Deployment
   └── ReplicaSet
           └── Pods
                 └── Containers