# SYSTEM DESIGN MASTER HANDBOOK 
Covers 90% of system design:
Because almost every real system is built using combinations of:
Routing + Scaling + Storage + Async + Reliability + Observability.

## 20 Categories

1. Traffic Routing & Networking
* Anycast DNS – route users to nearest region
* Forward Proxy – client-side control (corporate, privacy)
* Reverse Proxy – server-side entry (Nginx, Envoy)
* L4 Load Balancer – TCP/UDP routing
* L7 Load Balancer – HTTP aware routing
* Internal Load Balancer – service-to-service
* External Load Balancer – internet traffic
* API Gateway – auth, rate limit, routing

2. Scaling Reads
* Caching (Redis, Memcached)
* Cache Aside Pattern
* Read Replicas
* Indexing (B-Tree, Hash, Full-text)
* CDN
* Search Index
* Bloom Filters
* Request Coalescing
* Read Repair

3. Scaling Writes
* Sharding
* Partitioning
* Consistent Hashing
* Salting (hot key fix)
* Batching
* Asynchronous Writes
* Write Buffering
* Append-Only Logs
* Write Ahead Logging

4. Data Distribution
* Partitioning vs Sharding
* Hashing
* Consistent Hashing
* Range Sharding
* Geo Sharding
* Salting
* Replication

5. Real-Time Systems
* WebSockets
* SSE
* Long Polling
* Redis Pub/Sub
* Kafka Streams
* Push Notifications
* Presence Systems

6. Long Running Processes
* Message Queues
* Worker Pools
* Workflow Engines
* Saga Pattern
* Compensating Transactions
* Cron / Schedulers
* Delayed Queues

7. Failure Handling & Reliability
* Retries
* Exponential Backoff
* Idempotency
* Circuit Breaker
* Timeouts
* Bulkheads
* Self Healing
* Failover
* Replication

8. Read / Write Separation
* CQRS
* Responsibility Segregation
* Command APIs
* Query APIs
* Materialized Views
* Eventual Consistency

9. Event Driven Architecture
* Pub-Sub
* Event Sourcing
* CDC
* Fan-Out
* Fan-In
* Stream Processing

10. Deployment Strategies
* Blue Green
* Canary
* Rolling
* Shadow Traffic
* Feature Flags

11. Observability
* Metrics
* Logging
* Distributed Tracing
* Error Handling
* Alerts
* Dashboards
* SLO / SLA / Error Budget

12. Security
* Authentication vs Authorization
* OAuth / JWT
* Rate Limiting
* Secrets Management
* Encryption at Rest & Transit

13. Performance Optimization
* Pagination
* Lazy Loading
* Compression
* Connection Pooling
* Prefetching
* Local Cache

14. Storage Strategies
* Hot vs Cold Storage
* Tiered Storage
* Object Storage
* Column Stores
* Time Series DB
* Graph DB

15. Interview Power Techniques
* Salting
* Hedged Requests
* Shadow Writes
* Read Repair
* Cache Stampede Control
* Write Behind Cache
* Fan Out / Fan In

16. Core Trade-offs
* CAP Theorem
* Latency vs Consistency
* Cost vs Performance
* Availability vs Accuracy

17. Simple Diagram

[ User / Client / Mobile App / Browser ]
                 |
                 v
        [ Forward Proxy (Optional) ]
      (Corporate proxy, VPN, filtering)
                 |
                 v
        [ CDN / WAF (Optional) ]
     (Caching, DDoS protection, TLS)
                 |
                 v
        [ External Load Balancer ]
      (L4/L7 – AWS ALB / NLB / Nginx)
                 |
                 v
            [ API Gateway ]
  (Auth, Rate Limit, Routing, API Keys)
                 |
                 v
        [ Reverse Proxy Layer ]
      (Nginx / Envoy / HAProxy)
                 |
                 v
      [ Internal Load Balancer ]
   (Service-to-service balancing)
                 |
                 v
      +----------------------------+
      |        Microservices       |
      |                            |
      |  [Auth Service]            |
      |  [User Service]            |
      |  [Order Service]           |
      |  [Payment Service]         |
      |  [Notification Service]    |
      +----------------------------+
        |        |        |       
        |        |        |
        v        v        v
     [Redis]  [Message Queue]  [Search]
   (Cache)   (Kafka/RabbitMQ) (Elastic)
        |
        v
     [ Primary Database ]
   (Postgres / MySQL / MongoDB)
        |
        v
     [ Read Replicas ]

18. Components 

| Component              | Responsibility                           |
| ---------------------- | ---------------------------------------- |
| Forward Proxy          | Client-side filtering, VPN, org policies |
| CDN                    | Caching, TLS termination, DDoS           |
| External Load Balancer | Distribute traffic to API Gateway        |
| API Gateway            | Auth, rate limit, routing                |
| Reverse Proxy          | Path-based routing, security             |
| Internal Load Balancer | Service-to-service traffic               |
| Microservices          | Business logic                           |
| Redis                  | Caching, sessions                        |
| Message Queue          | Async communication                      |
| Database               | Persistent storage                       |
| Read Replicas          | Scale read traffic                       |


19. Detailed Diagram

┌────────────────────────────────────────────────────────────┐
│                   Users / Clients                          │
│        (Browser, Mobile, IoT, Web Apps)                    │
└────────────────────────────────────────────────────────────┘
                |
                v
      ┌────────────────────────────────┐
      │ Forward Proxies (Optional)      │
      │ (Corp Proxy / VPN / ISP Proxy)  │
      └────────────────────────────────┘
                |
                v
┌────────────────────────────────────────────────────────────┐
│                Global DNS / Anycast                         │
│         (Geo-routing, Failover)                             │
└────────────────────────────────────────────────────────────┘
                |
                v
┌───────────────┬────────────────────┬──────────────────────┐
│ CDN Region A  │ CDN Region B        │ CDN Region C         │  ← multiple CDNs
│ (Cache, WAF)  │ (Cache, WAF)        │ (Cache, WAF)         │
└───────────────┴────────────────────┴──────────────────────┘
                |
                v
┌───────────────┬────────────────────┬──────────────────────┐
│ External LB A │ External LB B       │ External LB C        │  ← multiple LBs
│ (L4/L7)       │ (Active/Active)     │                      │
└───────────────┴────────────────────┴──────────────────────┘
                |
                v
┌───────────────┬────────────────────┬──────────────────────┐
│ API Gateway #1│ API Gateway #2      │ API Gateway #3       │  ← multiple gateways
│ (Stateless)   │ (RateLimit/Auth)    │                      │
└───────────────┴────────────────────┴──────────────────────┘
                |
                v
┌────────────────────────────────────────────────────────────┐
│ Reverse Proxy / Service Mesh Ingress                        │
│ (Envoy / Nginx / Istio Ingress)                             │
└────────────────────────────────────────────────────────────┘
                |
                v
┌───────────────┬────────────────────┬──────────────────────┐
│ Internal LB A │ Internal LB B       │ Internal LB C        │  ← multiple internal LBs
│ (Service-to-  │ (Zone-aware)        │                      │
│ service)      │                     │                      │
└───────────────┴────────────────────┴──────────────────────┘
                |
                v
┌────────────────────────────────────────────────────────────┐
│                   Microservices                            │
│                                                            │
│ ┌────────────┐ ┌────────────┐ ┌────────────┐             │
│ │ User Svc   │ │ Order Svc  │ │ Payment Svc│             │
│ │ Inventory  │ │ Notification│ │ Search Svc│             │
│ └────────────┘ └────────────┘ └────────────┘             │
│                                                            │
│  Patterns applied here:                                    │
│  • Circuit Breaker                                         │
│  • Retries + Backoff                                      │
│  • Timeouts                                               │
│  • Bulkheads                                              │
│  • Batching                                               │
└────────────────────────────────────────────────────────────┘
                |
        ┌───────┴────────┐
        v                v
┌───────────────┐  ┌────────────────────────┐
│ Redis Cluster │  │ Real-Time Channels      │
│ (Cache, Locks │  │                        │
│  Rate limit)  │  │ • WebSockets           │
└───────────────┘  │ • SSE                  │
        |            │ • Long Polling        │
        v            └────────────────────────┘
┌────────────────────────────────────────────────────────────┐
│                Async & Eventing Layer                      │
│                                                            │
│ ┌────────────┐   ┌────────────┐   ┌────────────┐         │
│ │ Kafka      │   │ RabbitMQ   │   │ SQS/PubSub │         │
│ └────────────┘   └────────────┘   └────────────┘         │
│                                                            │
│ Producers → Topics → Consumers                             │
└────────────────────────────────────────────────────────────┘
                |
                v
┌────────────────────────────────────────────────────────────┐
│                    Worker Pools                            │
│ (Email, Billing, Indexing, Analytics, Webhooks)            │
│                                                            │
│ • Auto-scaled                                             │
│ • Retry + DLQ                                             │
│ • Idempotent                                              │
└────────────────────────────────────────────────────────────┘
                |
                v
┌────────────────────────────────────────────────────────────┐
│                   Data Layer (CQRS)                        │
│                                                            │
│   WRITE PATH                    READ PATH                  │
│   ──────────                    ─────────                  │
│   Command Svc                   Query Svc                  │
│        |                              |                     │
│        v                              v                     │
│ ┌──────────────┐          ┌────────────────────┐          │
│ │ Sharded DBs  │          │ Read Replicas       │          │
│ │ (Writes)     │          │ (Optimized Reads)   │          │
│ └──────────────┘          └────────────────────┘          │
│        |                              |                     │
│        v                              v                     │
│ ┌────────────────────┐     ┌────────────────────┐         │
│ │ Event Stream       │────▶│ Indexing Engine     │         │
│ │ (CDC / Events)     │     │ (Elastic/OpenSearch)│         │
│ └────────────────────┘     └────────────────────┘         │
└────────────────────────────────────────────────────────────┘
                |
                v
┌────────────────────────────────────────────────────────────┐
│           Monitoring / Observability / Resilience          │
│                                                            │
│ Metrics: Prometheus / CloudWatch                            │
│ Logs: ELK / Loki                                           │
│ Traces: Jaeger / OpenTelemetry                              │
│ Alerts: PagerDuty                                          │
│ Health Checks / SLOs / SLIs                                 │
└────────────────────────────────────────────────────────────┘

20. Explanation
Users hit DNS Anycast and are routed to nearest region. CDN serves static content and cached APIs. Requests go through external load balancer to API Gateway for auth and rate limiting. Ingress and service mesh route traffic to microservices. Redis handles cache, session and rate limits. Async events go through Kafka/RabbitMQ to worker pools. We follow CQRS: writes go to sharded primary DB, CDC emits events to update search index. Reads are served from cache or search index with fallback to read replicas. Observability tracks logs, metrics, traces and alerts.