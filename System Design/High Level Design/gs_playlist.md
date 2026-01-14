# System Design (Gaurav Sen Playlist Notes) 

### How to start with distributed systems?
1: Vertical scaling: Optimise precision and increase throughput with the same resources 
2: Preprocessing (e.g cron job) : prepare before hand during non-peak hours 
3: Backups: Keep backups and avoid single point of failure 
4: Horizontal scaling: Get more resources 
5: Microservice architecture 
6: Distributed system (partioning)
7: Load distribution 
8: Decoupling 
9: Logging and Metrics (Analytics, Auditing, Reporting, ML)
10: Extensible

## Pizza Delivery System

### High Level Design (System-level, architecture, modules, flow)
1. Order overload -> More recruitment
2. Complexity -> Seperation of Concerns
3. Mishaps -> Fault Tolerance
4. User App, Restaurant System, Order Management, Delivery Partner System, Payment System, Notification System, Database

### Low Level Design (Class-level, code structure, functions, Data structures)
1. Classes: User, Order, Pizza, Cart, DeliveryAgent, Payment
2. Functions: placeOrder(), assignDelivery(), calculatePrice()
3. DB tables & fields
4. APIs & method logic

HLD = WHAT & HOW modules connect
LLD = HOW code is written inside modules

## Horizontal vs Vertical Scaling
Horizontal Scaliing (Multiple servers)
1. Load Balancing Required
2. Resilient
3. Network call (RPC - Remote Procedure Call) (slow)
4. Data Inconsistency
5. Scales well as users increase

Vertical Scaliing (Single server)
1. No load balancing
2. Single point of failure
3. Inter process communication (fast)
4. Consistent
5. Hardware Limit

## Load Balancing (Consistent Hashing)
Load balancing distributes requests across servers.
You can use `hash(r_id) % n_servers` to get the server index for a request `r_id`.
Drawback: if you add an extra server `n_servers` changes and `r_id` will end up on a different server. This is bad because often we want to map requests with the same ids consistently to the same servers (there could e.g. be cached data there that we want to reuse)

### Consistent Hashing
Consistent hashing is a load-balancing technique designed to minimize remapping of keys (requests, user IDs, cache keys, etc.) when the number of servers changes.
Consistent hashing hashes with a constant denominator `M`, e.g. `hash(r_id) % M`, and then maps the resulting integer onto a server index. Each server has a range of integers that map to their index.
So that if an extra server is added, the hashing function stays the same, and one can then change the range-to-server-index mapping slightly so that it remains likely that an `r_id` gets mapped to the same server as before the server addition.

### Where consistent hashing is used
Distributed caches → Memcached, Redis Cluster
Databases → Cassandra, DynamoDB
CDNs
Load balancers
Sharded systems

## Core idea of consistent hashing
When a server is added or removed, only a small fraction of keys should move.
Instead of hashing directly to a server index, consistent hashing:
Hashes both keys and servers into the same hash space
Assigns each key to the nearest server in that space

### Hash ring (intuition)
Imagine a circle (0 → M−1) → hash ring
Servers are placed on the ring using:
hash(server_id)
Requests/keys are placed using:
hash(key)
A key is assigned to the next server clockwise
0 ───────────────► M
|                 |
|   S1      S2    |
|        K        |
|                 |
◄─────────────────

### What happens when a server is added?
New server occupies one position on the ring
It only steals keys from its immediate predecessor
Most keys stay on the same server
Key movement ≈ 1 / number_of_servers

### What happens when a server is removed?
Only the keys assigned to that server move
They go to the next server on the ring

## What is a Message Queue and Where is it used?
Messaging Queues are widely used in asynchronous systems. Message processing in an asynchronous fashion allows the client to relieve itself from waiting for a task to complete and, hence, can do other jobs during that time. It also allows a server to process its jobs in the order it wants to.

Messaging Queues provide useful features such as persistence, routing, and task management. We will be discussing the benefits of a message queue in future videos.

A system having a message queue can move to higher-level requirements while abstracting implementation details of message delivery and event handling to the messaging queue.

The 'queue' is just a name for this data structure. In practice, it could be storing messages using any policy. Some examples of message queues are Kafka and RabbitMQ. They are widely used for various purposes, such as command query request segregation (CQRS) and event sourcing.

## Microservice vs Monolith
Microservices are a hot topic in system design interviews. It is important to know why we use them instead of monolithic systems. The short answer is Scalability. The detailed one would be:

Advantages:
1) The microservice architecture is easier to reason about/design for a complicated system.
2) They allow new members to train for shorter periods and have less context before touching a system.
3) Deployments are fluid and continuous for each service.
4) They allow decoupling service logic on the basis of business responsibility
5) They are more available as a single service having a bug does not bring down the entire system. This is called a single point of failure.
6) Individual services can be written in different languages.
7) The developer teams can talk to each other through API sheets instead of working on the same repository, which requires conflict resolution.
8) New services can be tested easily and individually. The testing structure is close to unit testing compared to a monolith.

Microservices are at a disadvantage to Monoliths in some cases. Monoliths are favorable when:
1) The technical/developer team is very small
2) The service is simple to think of as a whole.
3) The service requires very high efficiency, where network calls are avoided as much as possible.
4) All developers must have a context of all services.

## Sharding
Sharding a database is a common scalability strategy for designing server-side systems. The server-side system architecture uses concepts like sharding to make systems more scalable, reliable, and performant.

Sharding is the horizontal partitioning of data according to a shard key. This shard key determines which database the entry to be persisted is sent to. Some common strategies for this are reverse proxies.

Database interviews ask for concepts like sharding to make databases more performant and available. This makes horizontal partitioning a logical choice.

Sharding is basically a hiearchical way to index databases.
One problem is that you have to split the database somehow. What do you split on?
You only shard shards when the shard grow too big.

## Caching
Caching is an amazingly effective technique to reduce latency. It helps build scalable, distributed systems. 
Benefits of a cache:

1. Saves network calls
2. Avoids repeated computations
3. Reduces DB load

Drawbacks of a cache:
1. Can be expensive to host
2. Potential thrashing
3. Eventual consistency

Cache Write Policies:
1. Write-through
2. Write-back
3. Write-around

Cache Replacement Policies:
1. LRU
2. LFU
3. Segmented LRU

Cache Placement:
1. Client-Side Cache (Browser, Mobile)
2. CDN
3. Load Balancer
4. Application-Level Cache - Inside app servers
5. Distributed Cache (Most Important) - Between application and database (Redis, Memcache)
6. DB Cache 

## Single Point of Failure (SPOF)
A single point of failure(SPOF) in computing is a critical point in the system whose failure can take down the entire system. A lot of resources and time is spent on removing single points of failure in an architecture/design. 

### Common SPOFs
Coordinators, proxies, load balancers
Databases (single primary)
Auth / config services

### How to Reduce SPOF
Redundancy → multiple instances
Replication → copy data across nodes
Failover & backups → quick recovery
Load balancing → no single node dependency
Horizontal scaling → add machines
Partitioning → split data/workload
Multi-region deployment → survive data-center/region failures

### Important Notes
Prefer stateless services
Use health checks & auto-failover
Multi-region setups often relax strong consistency (CAP theorem)

## CDN
Content Delivery Networks are a bunch of servers spread across the globe to serve information. These networks are available on rent to deliver static content quickly to nearby users.

Some examples of CDNs are Amazon CloudFront and the Akamai CDN. They are (relatively) cheap to rent and have high availability. They also provide pluggable algorithms to invalidate and fetch data.

### CDN Servers
Network of geo-distributed servers
Serves static content from locations close to users
Rented services (e.g., CloudFront, Akamai)

### Why CDNs are Used
Reduce latency
Decrease load on origin servers
Improve availability & reliability
Faster content delivery to global users

### Basic Idea
Cache content at edge servers
User requests served from nearest edge
Fetch from origin only on cache miss

### Problems with Centralized Caching
High latency for distant users
Single point of failure
Network congestion
Localized Geo-Distributed Cache
Multiple cache nodes across regions
Requests routed to nearest location

## Publisher Subscriber Model
Microservices benefit from loose data coupling, which is provided by a publish subscribe model. In this model, events are produced by a publishing service and consumed by downstream services.

Designing the micro service interactions involves event handling and consistency checks. We look into a pub-sub architecture to evaluate it's advantages and disadvantages compared to a request response architecture.

This type of architecture relies on message queues to ensure event passing. An example would be rabbitMQ or Kafka. The architecture is common in real life scenarios and interviews.

If there is no strong consistency guarantee to made for transactions, an event model is good to use in microservices. Here are the main advantages:
1) Decouples a system's services.
2) Easily add subscribers and publishers without informing the other.
3) Converts multiple points of failure to single point of failure.
4) Interaction logic can be moved to services/ message broker.

Disadvantages:
1) An extra layer of interaction slows services
2) Cannot be used in systems requiring strong consistency of data
3) Additional cost to team for redesigning, learning and maintaining the message queues.

This model provides the basis for event driven systems

## Event Driven Systems
Event-driven systems produce, pass, and persist events.
They evolved from the publisher–subscriber model.
Events are immutable and can be replayed to rebuild system state.
Event replay allows systems to recover and self-heal after failures.

### Reliability and Messaging
Idempotency and retry mechanisms reduce transaction failures.
Messages can be retried until:
The receiver processes the event
An acknowledgment is received
Message queues handle event persistence and retries.

### Event Sourcing and CQRS
Event-driven architecture is closely related to:
Event Sourcing
CQRS
System state is derived by replaying stored events rather than storing mutable state.

### Advantages
Loose coupling between services.
Services can independently subscribe to events.
Easy to extend functionality by adding new consumers.
Developers can focus on business logic.

### Disadvantages
Hard to trace and reason about request flow.
Publishers are unaware of all event consumers.
Debugging and monitoring can be complex.

### Use Cases
Distributed systems like version control (Git) and gaming platforms
Systems requiring scalability, resilience, and asynchronous processing

## NoSQL Databases
NoSQL is a popular database storage model.
Data is commonly stored as key–value pairs.
Compared with RDBMS (SQL-based systems), NoSQL focuses on scalability and flexibility.
Cassandra is often used as an example of NoSQL architecture.

### Key Features
Sharding enables horizontal scaling by distributing data across nodes.
Redundancy improves fault tolerance and availability.
Load balancing distributes traffic evenly across the cluster.
Compaction optimizes storage and read performance.
Designed to handle large-scale, distributed workloads efficiently.

### Advantages
High scalability and availability
Handles large volumes of data and traffic
Flexible schema design

### Disadvantages
Limited support for complex transactions
Weaker consistency guarantees compared to RDBMS
More complex data modeling and operations

### SSTable (Sorted String Table):
Immutable data files where Cassandra stores persisted data on disk.
Each SSTable contains sorted key-value pairs.

## API Design
An API is a documented way for external consumers to interact with your code, specifying parameters, return types, and possible errors.
Misnaming APIs or adding unnecessary parameters can lead to confusion and poor API design.
Additional parameters in API calls can be acceptable for optimization purposes, especially when performance is a critical concern.
Design API errors based on common expectations and the responsibilities of your service. Avoid returning generic errors for all cases.
Plan the routing and actions of your API carefully to ensure clarity and prevent ambiguity in the API calls.
Avoid side effects in API calls; keep the actions focused on a single responsibility and ensure atomicity when necessary.
Break down large responses using pagination or fragmentation to maintain efficiency and prevent overwhelming the network.
Consider data consistency needs; decide if perfect consistency is crucial or if slight delays or cached responses are acceptable for certain use cases.

## Tinder Architecture
1. Store Profiles (Images) – 5 images per user
2. Recommend matches - (No. of active users)
3. Note matches - × 10^-3
4. Direct Messaging

File vs Blob (Binary Large Object)
Access Control - Needed but can be implemented using file
Mutability - Needed but can be handled by new file
Transaction (ACID) - Not needed
Indexes (Search) - Not needed 

Advantages of file - 
Cheaper
CDN
Select * nightmare
File url

Client Application (Mobile): The user's mobile app, sending requests and storing some local information
Gateway Service: The central entry point that authenticates requests and routes them to the correct internal service
Profile Service: Manages user registration, profile details, and authentication
Image Service: Stores and retrieves user images in a distributed file system, with references in its database
Session Service: Maintains mappings of user IDs to active connections for real-time communication
Matcher Service: Records confirmed matches between users and validates permissions for direct messaging
Recommendation Service: Suggests profiles to users, using specialized databases for efficient queries based on location, age, and gender

## How NETFLIX onboards new content: Video Processing at scale
1. Different Formats - Codec
2. Different Resolutions - 4k, 1080, 720
FxR -> No of videos to process

### Chunking (Segmenting video)
Videos are split into small chunks (2–10 seconds each)
Each chunk exists in multiple qualities

### Storage & CDN Distribution
Processed videos are stored in Netflix’s cloud infrastructure
Distributed to Open Connect CDN servers worldwide
Content is cached close to users

### Result:
Faster playback
Less buffering
Lower latency

## Capacity Planning and Estimation: How much data does YouTube store daily?
Esmitate YouTube’s daily video storage requirements
NO. OF USERS = 1B
RATIO OF UPLOADERS:USERS = 1:1000
NO. OF UPLOADERS = 1B / 1000 = 1M
AVG. LENGTH OF VIDEO = 10 MINUTES
TOTAL UPLOADED VIDEO = 1M * 10 = 10M MINUTES
TOTAL VIDEO SIZE = 10M * 3MB = 30 TB

2 HOUR MOVIE AVG. SIZE = 4 GB
OPTIMISED CODEC AND COMPRESSION SAVINGS = 90%
2 HOUR YOUTUBE VIDEO AVG. SIZE = 4 / 10 GB = 0.4 GB
1 MINUTE YOUTUBE VIDEO AVG. SIZE = 0.4 / 120 GB = 3 MB

Youtube reports 600 hrs of new content every minute
We have assumed 10^7 minutes = 115 hrs

## How databases scale writes: The power of the log
Databases with heavy write workloads need sequential, append-only writes.
Log-Structured Merge Trees (LSM Trees) achieve this and scale writes far better than B+ Trees.

### Request Condensing
Multiple writes to same key → keep latest only
Reduces write volume
### Log using Linked List
Writes appended sequentially (like a log)
Fast, avoids random disk I/O
### B+ Tree vs Linked List
B+ Tree: random writes → slow for heavy writes
Log: sequential writes → high throughput
### Sorted String Table (SSTable)
Log is flushed to disk as sorted, immutable files
Enables efficient reads
### Compaction
Merge SSTables
Remove old key versions
Trades background writes for faster reads
### Bloom Filters
Quickly checks if key may exist in an SSTable
Prevents unnecessary disk reads

## Distributed Consensus and Data Replication strategies on the server

### Master–Slave Replication
Master handles writes, slaves handle reads
Improves availability & backups
Trade-off: possible replication lag → stale reads

### Distributed Consensus
Ensures all nodes agree on a value or leader in a distributed system
Used for:
Leader election
Metadata consistency
Coordinating transactions

### 2-Phase Commit (2PC)
Ensures atomic distributed transactions
Phase 1: Prepare
Phase 2: Commit / Abort
Blocking if coordinator fails

### MVCC (Multi Version Concurrency Control)
Readers don’t block writers
Multiple versions of data maintained
Improves concurrency and consistency

### SAGAs
Long transactions split into smaller steps
Each step has a compensating rollback action
Used in microservices

### Quorum
Operation succeeds when majority agrees
Improves fault tolerance.
Used in Cassandra, DynamoDB

### Split Brain Problem
Network partition causes two masters/leaders
Leads to data inconsistency
Prevented using:
Quorum
Fencing tokens
Consensus protocols (Raft/Zookeeper)

## Designing a location database: QuadTrees and Hilbert Curves
Location-based databases are extensively used by apps like Google Maps, Uber, and Swiggy. Data structures and algorithms that allow spatial or location-based queries are Quadtree and the Hilbert Curve

### Zipcodes / Pincodes
Administrative identifiers
Not spatially uniform
Not reliable for proximity search
Used only for display, not indexing

### Location data must support:
Fast nearby search
Range queries
Scalable partitioning
Distance measurement

### Two core goals:
Measurable distance
Proximity preservation

#### Measurable Distance
We convert (lat, lon) into a single numeric key using:
GeoHash
Hilbert curve
Z-order curve

This gives:
Uniform distribution across space
Easy sharding using ranges
B-tree / LSM friendly indexing
Multi-level zoom using prefixes

#### Proximity Preservation
Nearby locations should have similar keys
Space-filling curves ensure:
Nearby points → Nearby numbers
So range scans become spatial queries
Hilbert curve preserves locality better than Z-order

QuadTrees
Recursively divide map into 4 regions
Each node represents a square area
Good for hierarchical spatial partitioning
Used in map tiling
But pointer-heavy for DB storage

## Data Consistency and Tradeoffs in Distributed Systems
Consistency - Any user's data should be same across both servers
Single point of failure
Cost of vertical scaling gets high (limit is also there)
Latency is high

### Two Generals Problem 
Two generals must attack at the same time to win
They communicate using messengers who may get lost

### The Two Generals Problem proves:
Perfect coordination over unreliable networks is impossible
You can only reach probabilistic confidence, never certainty

### Real-World Impact
Explains why:
| System              | Behavior                                     |
| ------------------- | -------------------------------------------- |
| TCP                 | Uses retries, but still not perfect          |
| Databases           | Use timeouts and retries                     |
| Paxos / Raft        | Need majority, not full certainty            |
| Distributed commits | Cannot be perfectly guaranteed with failures |

### Leader–Follower Model (Primary–Replica)
One node is the Leader (primary)
Others are Followers (replicas)

### How it works
Client sends write → Leader
Leader writes to its log
Leader replicates to followers
Followers acknowledge
Leader commits and responds

### Two-Phase Commit (2PC)
Used to keep multiple databases consistent in one transaction

Phase 1 — Prepare
Coordinator asks all participants:
“Can you commit?”

Participants reply:
YES (prepared)
NO (abort)

Phase 2 — Commit / Abort
If all YES → Coordinator says COMMIT
If any NO → Coordinator says ABORT
Participants follow

## 5 Tips for System Design interviews
1. Don't get into details prematurely
2. Avoid fitting requirements to a set architecture in mind
3. Keep it simple, stupid! Remember to look at the big picture and avoid too many hacks when solving.
4. Have justifications for the points you make. Don't use buzzwords or half-hearted thoughts in your design.
5. Be aware of the current solutions and tech practices. A lot of solutions can be purchased off the shelf which simplifies implementation. You should be able to argue for a custom implementation with its pros and cons.

### Three major points evaluated during the interview:
1. Clarity of Thought
a. Express your thoughts in a clear manner
b. Justify your decisions. Critical reasoning and argument are key to a successful software design
c. When faced with a problem, use standard approaches to mitigate it. For example, say you are faced with an availability problem. State that replication and partitioning help increase availability in general, and move on to offer a solution
d. Don’t make points without thinking them through. Half-hearted attempts at solving problems are frowned upon heavily
2. Know about existing solutions
a. Stay up to date with the current solutions in the market. This includes products and design practices. If NoSQL is being adopted left right and center, you need to be aware of it
b. Know when to pick a solution vs. building something custom. If you name a product, you should be (generally) aware of the features it provides
c. Design practices enable you to meet custom requirements. Examples are decoupling systems, load balancing, sticky sessions, etc
3. Flexibility
a. Switch your targets as the requirements shift. If the interviewer wants to know about one particular part of the system, do it first
b. Never have a set architecture in mind. We all try to fit requirements to a system, but only after it has been shaped by the initial ones. A rigid attitude creates a brittle architecture. It will break before you do
c. Take a step back at times to make adjustments to the general architecture. Being focused on one part can narrow our vision and bloat those areas. There will be components which can be extracted out and extended to the rest of the system

## Designing INSTAGRAM: System Design of News Feed
### Functional Requirements:
Show a feed of posts from people a user follows
Feed should be sorted (chronologically or by relevance)
Support likes, comments, and media content (images, videos)
Users can follow/unfollow others
Users can post content (photos, videos, captions)

### Non-Functional Requirements
High availability: Instagram has hundreds of millions of users
Low latency: Feed should load within milliseconds
Scalability: Handle millions of posts per second
Consistency vs. freshness: Eventual consistency is acceptable for some feeds

### High-Level Flow:
User -> API Gateway -> Feed Service -> Cache / DB
Post Service -> Event Queue -> Feed Service -> Update cache

### Feed Generation Approaches
1. Pull Model (On-the-fly)
Generate feed when requested: fetch posts from followed users and merge
Easy, always fresh
High latency for users following many accounts

2. Push Model (Precomputed)
Precompute feed when users post: push post IDs to followers’ caches.
Low read latency
Expensive writes for users with millions of followers (“celebrity problem”)

3. Hybrid
Active users → push model
Less active users → pull model

### Pull vs Push - Hybrid Approach 
For celebs : Pull
For nomal : Push

### Data Modeling
User Table
User
- user_id (PK)
- username
- name
- profile_pic
- created_at

Follow Table
Follow
- follower_id
- followee_id
- created_at
- Primary Key (follower_id, followee_id)

Post Table
Post
- post_id (PK)
- user_id (FK)
- media_url
- caption
- created_at

Feed Table / Cache
Feed
- user_id
- list of post_ids (sorted by created_at or relevance)

### Scalability Considerations
1. Caching
Use Redis / Memcached to store precomputed feeds
Feed per user can be a sorted set (sorted by timestamp)
2. Sharding
Posts and users can be sharded based on user_id
3. Queueing
Use Kafka to propagate new posts to feed service asynchronously
4. Celebrity Problem
Users with millions of followers:
Cannot push to all followers immediately
Use pull model for followers of celebrity accounts
5. Media Storage
Store images/videos in CDN / S3 / Blob storage
Keep only metadata in database

### Scaling and Performance Tips
Pagination: fetch feed in chunks to reduce load
Lazy loading / Infinite scroll
Time decay ranking: prioritize newer posts
Rate limiting to protect APIs
Batch feed updates for efficiency

## System Design: TINDER as a Microservice architecture

### Core Requirements:
Store user profiles
Recommend profiles
Detect matches
Enable chat

1. Profile Storage
Profile metadata → NoSQL / SQL DB
Images → Distributed File Storage / Object Storage (S3, GCS)
Store image URLs in DB (not BLOBs)
### Why not BLOB?
Poor scalability
Hard CDN caching
Expensive DB storage

2. Swipes Handling
Client:
Stores swipe history locally
Uses Bloom Filter to avoid showing same user again

Server:
Receives swipe events
Sends to Matcher Service

3. Matching System
Matcher Microservice
Stores swipe pairs
If A likes B AND B likes A → Match
Creates match entry
Enables chat permission

DB:
Key: (userA, userB)
Value: swipe state

4. Chat System
Uses WebSockets / XMPP
Persistent TCP connections
Session Service maintains:
user → connection mapping

### Flow:
Sender → Chat Service → Session Service → Receiver

Benefits:
Real-time messaging
Low latency
Scales horizontally

5. Recommendation System
Users partitioned city-wise
Stored in Cassandra / DynamoDB
Uses Sharding
Recommendation filters:
Distance
Age
Gender preference
Activity

6. Data Partitioning
Two options:
NoSQL
Cassandra / DynamoDB
Auto sharding
SQL
Horizontal sharding
City-based partition key

7. Supporting Components
Load Balancers
CDN for images
Message Queue (Kafka / SQS) for swipe events
Cache (Redis) for hot profiles
Rate limiting
Metrics & logging

#### Final Architecture Flow
Client
  ↓
API Gateway
  ↓
Profile Service
Matcher Service
Recommendation Service
Chat Service
  ↓
Databases + Object Storage

## WhatsApp System Architecture (System Design)

### Functional Requirements
Send & receive messages
Read receipts
Last seen status
Group messaging
Image / media sharing

### Non-Functional Requirements
Scalability
Low latency
Message ordering
Retry mechanism
Idempotency
High availability
Load balancing

### High Level Architecture
Client → Load Balancer → Chat Gateway → Message Service
                               ↓
                        Kafka / MQ
                               ↓
                      Message Storage DB
                               ↓
                        Notification Service

1. Message Sending Flow
Sender sends message via WebSocket
Chat Gateway forwards to Message Service
Message stored in DB
Event published to Queue
Receiver notified via WebSocket

2. Message Ordering
Use timestamp + sequence ID
Messages stored and delivered in sorted order per conversation

3. Retry & Idempotency
Each message has unique messageId
If retry occurs → duplicate ignored
Receiver acknowledges delivery

4. Read Receipts
States:
Sent
Delivered
Read
Stored in message metadata table

5. Last Seen
Updated when user disconnects
Stored in Redis for fast access
Periodically synced to DB

6. Group Messaging
Message stored once with groupId
Published to Kafka topic partitioned by groupId
Each user session service subscribes
Only online users receive instantly
Offline users pull from storage later

Storage Model
Message Table
messageId | groupId | senderId | content | timestamp

User Offset Table
userId | groupId | lastReadOffset

Users maintain offsets, not message copies
Delivery Flow
Producer → Kafka
Kafka keeps ordered stream
Consumers pull by offset

#### Delivery Logic
Online User
Message pushed instantly via WebSocket

Offline User
Message stays in Kafka / DB
User fetches from last offset when online

7. Image / Media Sharing
Upload image to Object Storage (S3 / GCS)
Store URL in message
CDN used for fast delivery

8. Databases
| Data      | Storage              |
| --------- | -------------------- |
| Messages  | Cassandra / DynamoDB |
| Users     | SQL / NoSQL          |
| Last seen | Redis                |
| Media     | Object Storage       |

9. Scalability
WebSocket servers horizontally scalable
Kafka handles burst traffic
DB sharded by userId

10. Reliability
Message queue ensures no loss
Acknowledgement system
Retry on failure

## System Design Interview: TikTok architecture 
1. Client Layer
Multiple devices (mobile/web) interact with backend services for:
Uploading videos
Viewing feeds
Playing videos

2. Ingestion Service
Purpose: Handles video uploads
Flow:
Client → Ingestion Service

Responsibilities:
Authenticate user
Validate video
Generate videoId
Upload raw video to S3
Publish event to Video Events queue

Why async?
→ Upload must be fast, processing can be delayed

3. Video Events (Kafka / Queue)
Acts as event stream:
video_uploaded(videoId)

Benefits:
Decouples upload from processing
Enables retry
Fault tolerant
Scales independently

4. Workers (Video Pipeline)
Workers consume events and perform:
Transcoding (240p, 480p, 720p)
Thumbnail generation
Compression
Moderation
Format normalization

Outputs:
Processed video → S3
Metadata → NoSQL DB

5. Video Database (S3)
Stores:
Raw video
Processed video versions

Why S3:
11 9s durability
Cheap

CDN integration
Massive throughput
Multipart upload

6. Video Metadata (NoSQL)
Stores:
videoId → url, userId, tags, likes, views, timestamp

Why NoSQL:
Key based access
Horizontal scaling
Feed generation friendly
DynamoDB / Cassandra style

7. User Service + SQL
Stores:
User profile
Followers
Preferences

SQL used because:
Relational integrity
Transactions
Profile consistency

8. Video Service
Acts as read orchestrator:
Fetch metadata
Generate feed
Apply ranking logic
Return CDN URLs

9. CDN (Content Delivery Network)
Clients fetch videos directly from CDN:
Client → CDN → S3
Backend is NOT in data path

Benefits:
Low latency
High bandwidth
Global caching
Reduced backend load

10. End-to-End Upload Flow
Client
 → Ingestion Service
 → S3 (raw)
 → Kafka
 → Workers
 → S3 (processed)
 → Metadata DB

11. End-to-End Playback Flow
Client
 → Video Service (metadata)
 → CDN
 → S3

 12. Why This Architecture Works
| Requirement          | How satisfied             |
| -------------------- | ------------------------- |
| High availability    | CDN + Kafka + replication |
| Low latency          | CDN + cache               |
| Eventual consistency | Async pipeline            |
| Fault tolerance      | Kafka replay              |
| Scalability          | Stateless services        |
| Read heavy optimized | CDN offloads              |
