# DevOps

1. What is DevOps
DevOps is a set of practices and cultural principles that combine development and operations to automate software delivery, improve reliability, and reduce time to market

Key ideas:
Collaboration between Dev & Ops
Automation
Faster and reliable releases

2. Four Pillars of DevOps
- CI/CD - Automated build, test, and deployment pipelines
- Automation – Scripts and tools to remove manual work
- Infrastructure as Code (IaC) – Managing infrastructure via code
- Monitoring & Observability – Tracking system health and performance

3. Continous Delivery vs Continous Deployment
- Continuous Delivery
Code is automatically built and tested
Deployment to production requires manual approval

- Continuous Deployment
Every successful change is automatically deployed to production

- Quick memory trick:
Delivery → manual prod release
Deployment → automatic prod release

4. Incident Management Flow
Detection – alerts from monitoring (Grafana, Dynatrace etc.)
Impact assessment – check user impact, SLA violations
Mitigation – rollback, restart service, scale pods
Investigation – logs, metrics, traces
Root Cause Analysis (RCA)
Post-incident review

5. What a Kubernetes Deployment Manages
A Deployment manages a set of identical Pods and ensures the desired number of replicas are running

It also handles:
Rolling updates
Rollbacks
Scaling
Self-healing

So it is not just a YAML file, it is a controller managing pods in Kubernetes

6. Four Golden Signals (Monitoring)
For a production API you monitor:
1️⃣ Latency – response time
2️⃣ Traffic – number of requests
3️⃣ Errors – failed requests (4xx, 5xx)
4️⃣ Saturation – resource usage (CPU, memory)

These signals are often visualized using tools like:
Grafana
Dynatrace

7. What is a Runbook
A runbook is a documented step-by-step procedure used by operations teams to handle incidents or perform routine tasks

- Example runbook:
Issue: Pod CrashLoopBackOff
Step 1: kubectl get pods
Step 2: kubectl logs <pod>
Step 3: kubectl describe pod
Step 4: Check memory limits
Step 5: Restart deployment

- Why runbooks matter:
Standardized response
Faster incident resolution
Helps junior engineers handle outages

8. Kubernetes Pod Restart Debugging
Useful commands:
kubectl get pods
kubectl describe pod <pod-name>
kubectl logs <pod-name>
kubectl logs <pod-name> --previous
--previous shows logs from the previous crashed container

9. What Happens When cf push Runs
In Cloud Foundry:
1️⃣ CLI uploads application code
2️⃣ Platform detects runtime using buildpacks
3️⃣ Buildpack creates container image
4️⃣ App instance is started in container
5️⃣ Route is created and traffic is mapped

Buildpacks automatically detect languages like:
Java
Node.js
Python
Go

10. Deployment Strategies
- Blue-Green

Two environments:
Blue = current
Green = new

Switch traffic instantly

Pros:
Fast rollback
Zero downtime

- Canary

Gradual rollout:
5% → 20% → 50% → 100%

Pros:
Safer for large systems

- Rolling Deployment
Replace pods gradually

Example:
10 pods
update 2 at a time

11. Kubernetes CPU Spike Debugging

Typical debugging flow:

kubectl top pods
kubectl describe pod
kubectl logs pod
kubectl get events

Then check:
memory leaks
traffic spikes
infinite loops
bad deployments

12. Runbook vs RCA

Runbook
Instructions to resolve incidents

RCA (Root Cause Analysis)
Process of finding why the incident happened

Common RCA techniques:
5 Whys
Fishbone diagram
Log/trace analysis

13. SLA vs SLO vs SLI
- SLI (Service Level Indicator)

Actual measurement
Example:
API success rate = 99.8%

- SLO (Service Level Objective)
Target for reliability

Example:
API success rate should be ≥ 99.9%

- SLA (Service Level Agreement)

Contract with customers

Example:
99.9% uptime guaranteed
or financial penalty

## Moving from Development to DevOps
I started my career primarily as a backend developer working with technologies like Java, Spring Boot, and Python. My work mostly involved building features, writing APIs, and ensuring that the code was production-ready.

However, I noticed that my involvement in the lifecycle typically ended once the code was merged and deployed to production. I became curious about what happens after that — how real production systems are monitored, scaled, and maintained to ensure reliability for users.

During this time, my mentor was a DevOps engineer, which gave me exposure to areas like incident management, monitoring dashboards, and root cause analysis. I also got to observe how production outages are handled — including mitigation steps, communicating with stakeholders, and ensuring systems recover quickly.

This experience made me realize that DevOps plays a crucial role in bridging development and operations, ensuring that the systems we build actually run reliably at scale. That aspect of owning the system in production and improving its resilience is something I find very interesting.

Because of this, I want to move closer to the infrastructure and operations side, where I can combine my development background with DevOps practices like automation, monitoring, and system reliability.

14. How would you optimize a script processing 1M records?
- Measure first (find bottleneck)
→ top, htop, logs, profiling tools
- Improve logic/algorithm
→ Avoid nested loops, use efficient data structures, batch processing
- Add parallelism
→ Multithreading / multiprocessing / xargs -P / parallel jobs
- Optimize memory & CPU usage
→ Stream data instead of loading full file
→ Reduce redundant computations
- Reduce I/O operations
→ Minimize disk reads/writes, use buffering
- Use caching
→ Avoid recomputation (e.g., Redis)
- Optimize external calls
→ Reduce API calls, use retries + backoff
- Scale if needed
→ Containers + Kubernetes autoscaling
- Add reliability
→ Logging, error handling, retries, idempotency

15. Multithreading vs Multiprocessing
- Multithreading (Threads inside ONE process)
Fast, lightweight
Shared memory → risk of race conditions
Limited CPU usage (due to GIL in Python)
I/O-heavy tasks (waiting time):
API calls
File reading
Network requests

- Multiprocessing (Multiple separate processes)
Multiple processes → each has its own memory
Runs truly in parallel (different CPU cores)
CPU-heavy tasks:
Data processing
Image processing
Large computations

16. Liveness vs Readiness
- Liveness probe
→ Checks if app is alive
→ Restarts container if failed
- Readiness probe
→ Checks if app is ready to serve traffic
→ Removes pod from service if failed

17. Ingress vs Load Balancer
- Ingress
Layer 7 (HTTP routing)
Routes based on path/domain
Inside cluster
- Load Balancer
External entry point
Distributes traffic to services

18. Health checks
Health checks ensure application availability and are used by systems like Kubernetes to restart or reroute traffic

19. Monitoring vs Observability
- Monitoring
“Monitoring tells you WHAT is wrong.”
Tools: Prometheus, Grafana

Tracks predefined metrics:
CPU
Memory
Error rates
Uses dashboards & alerts

Example:
“CPU usage is 90%”

- Observability
“Observability helps you understand WHY it is wrong.”
Tools: Dynatrace, OpenTelemetry

Goes deeper into system behavior
Uses:
Logs
Metrics
Traces

Example:
“CPU is 90% because a specific API is stuck due to slow DB query”

20. 3 Pillars of Observability 
1. Metrics
Numbers over time
Example: latency, CPU
2. Logs
Detailed event records
Example: error messages
3. Traces
Request flow across services
Example: API → service → DB