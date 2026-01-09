# System Design Basics

## Basics of System Design Components and Techniques
DNS Resolution
Vertical Scaling -> Can't add resources while system is running -> Causes Downtime as restart is required after adding resources
Horizontal Scaling -> Add more servers -> Needs Load Balancer to distribute traffic -> In DNS, we give ip address of Load balancer (Amazon ELB - Elastic Load Balancer)
API Gateway (Route Routing) -> /auth -> Auth Service, /orders -> Order service
Each service is a EC2 machine (Elastic Compute)
Email Worker -> Queue (SQS - Simple Queue System)
Push/Pull mechanism - Push (Updates are sent) , Pull (Polling to check for updates) [SQS has pull mechanism - Long and Short polling]
Event Driven Architecture (Pub/Sub)- SNS (Simple Notification Service) - To notify through different methods (email, whatsapp) using Pub/Sub mechanism [Payment service publishes a transaction event, this event is listened by email worker, vendor service who are subscribed to payment service] 
Fan-out architecture - one request or event is sent to multiple services or consumers simultaneously
Master Slave Architecture - Primary node (Write), Read Replicas
Rate-limiting algorithms used to control traffic in systems and networks (Leaky bucket, Token Bucket)
Caching - Store frequently used data for speed
Content Delivery Network (Cloudfront) - Geographically distributed servers that deliver content to users from the nearest location
Anycast - Same IP on multiple servers → traffic goes to nearest/best server automatically

## Advanced System Design
Pre-warmup - Pre-warmup keeps serverless functions already running to avoid cold starts
Serverless (AWS Lambda) - You don’t manage servers. You just write functions, and the cloud provider runs them on demand
Virtualization - Technique of running multiple virtual systems (VMs) on a single physical machine by abstracting hardware resources (It works on any machine - no OS and 
libraries management)
Containerization (Docker) - Lightweight as it packages an application with its dependencies so it runs consistently across environments
Container orchestration (Kubernetes) - Manages multiple containers automatically — deployment, scaling, networking, healing

## Event Sourcing
Event - Represents something that already happened in the system
Event Sourcing - Instead of storing only current state, the system stores all events that led to the state. Current state = replay of events.
Lock in DB - A mechanism to prevent multiple transactions from modifying the same data simultaneously, ensuring consistency. Types: row lock, table lock, optimistic, pessimistic
State Management - The process of tracking and updating application data over time across requests, users, or services
Event Log - An event log is an append-only record of all events that happened in a system, stored in time order
Hydration - Rebuilding object/state from DB rows or event logs
Replay (Audit Trail/Time machine) - The process of reapplying past events in order to rebuild the current state of a system
Consumer Group - A group of consumers that share the load of reading a topic. Each partition is consumed by only one consumer within a group
Topic Partition - A topic is split into partitions to enable parallel processing and scalability. Each partition stores messages in ordered, append-only logs

## CQRS System Design Pattern




## Bloom Filter
A Bloom Filter is a space-efficient probabilistic data structure used to check whether an element is possibly present or definitely not present in a set
Uses a bit array (0s and 1s)
Uses multiple hash functions
## How to insert
To insert an element → hash it → set bits to 1
To check an element → hash it → check:
if any bit is 0 → definitely not present
if all bits are 1 → possibly present

username -> check
Works on false positives
Taken -> Taken 
Not Taken -> Taken (false positive)
Hash functions + Buckets
Bucket Size increase -> Collisions decrease

## Common Use Cases
Web caches → Check if a page/item might be cached before expensive lookup
Databases → Avoid unnecessary disk reads (used in Cassandra, HBase)
Spell checkers → Quickly test if a word might exist
Email spam filters → Detect known spam addresses
URL filtering → Check if a URL is possibly malicious
Distributed systems → Reduce network calls for membership checks
Blockchain / P2P systems → Fast transaction existence checks

