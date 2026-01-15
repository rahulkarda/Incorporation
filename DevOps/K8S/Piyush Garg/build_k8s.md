# Build Your Own Kubernetes - High Level Design

## Core Idea
Kubernetes always tries to make:
Actual State = Desired State

### Flow Explanation
1. Config JSON (Desired State)
User sends:
POST /config

With JSON like:
{ "replicas": 3 }

This is the Desired State
Stored in DB (Postgres / etcd style)

2. API Server
API Server:
Validates config
Stores it in DB
Acts as single entry point

3. Watcher / Controller Loop
Watcher continuously checks:
SELECT config FROM config_table FOR UPDATE SKIP LOCKED;

Purpose:
Avoid race conditions
Multiple controllers can run safely
One controller processes one config

4. Desired vs Actual State
Controller compares:
Desired	Actual
3 pods	1 running
Mismatch → action required

5. Docker / Runtime
Controller asks Docker:
Spin up containers
Kill extra containers

Until:
Actual State == Desired State

6. Continuous Reconciliation
Even after match:
If container crashes
If node fails
Watcher again fixes state

This is called:
Reconciliation Loop

### Where CQRS fits
Command: POST /config
Query: Read actual state
Separate write & read responsibility

## Kubernetes Mapping
| Your System   | Kubernetes         |
| ------------- | ------------------ |
| API Server    | kube-apiserver     |
| DB            | etcd               |
| Watcher       | Controller Manager |
| Docker calls  | Kubelet            |
| Desired state | Spec               |
| Actual state  | Status             |
