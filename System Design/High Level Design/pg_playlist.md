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
Command Query Responsibility Segregation
CQRS means separating write operations (Commands) from read operations (Queries) into different models or databases

### Why use CQRS
Write and read can scale independently
Works perfectly with Event Sourcing
Allows different DBs for read and write
### Trade-off
Eventual consistency
More system complexity

### CQRS with Different DBs
Write DB → PostgreSQL / SQL
Read DB  → MongoDB

## Back of Envelope Calculation - System Design Concept
Back-of-the-envelope calculations are estimates you create using a combination of thought experiments and common performance numbers to get a good feel for which designs will meet your requirements

### Power of two
Power	Approximate value	Full name	Short name
10	    1 Thousand	        1 Kilobyte	1 KB
20	    1 Million	        1 Megabyte	1 MB
30	    1 Billion	        1 Gigabyte	1 GB
40	    1 Trillion	        1 Terabyte	1 TB
50	    1 Quadrillion	    1 Petabyte	1 PB

### Latency numbers every programmer should know
Operation name	Time
L1 cache reference	0.5 ns
Branch mispredict	5 ns
L2 cache reference	7 ns
Mutex lock/unlock	100 ns
Main memory reference	100 ns
Memory is fast but the disk is slow.

Avoid disk seeks if possible
Simple compression algorithms are fast
Compress data before sending it over the internet if possible
Data centers are usually in different regions, and it takes time to send data between them

### Availability numbers
High availability is the ability of a system to be continuously operational for a desirably long period of time. High availability is measured as a percentage, with 100% means a service that has 0 downtime. Most services fall between 99% and 100%. Cloud providers Amazon, Google and Microsoft set their SLAs at 99.9% or above. Uptime is traditionally measured in nines. The more the nines, the better

### Tips
Back-of-the-envelope estimation is all about the process. Solving the problem is more important than obtaining results.
1. Rounding and Approximation
2. Write down your assumptions
3. Label your unit

### Commonly asked back-of-the-envelope estimations:
QPS, peak QPS, storage, cache, number of servers, etc

## Master Rate Limiting - System Design
Rate Limiting - A technique to restrict how many requests a client can make in a given time window to protect servers from abuse or overload
HTTP 429 - Too Many Requests is returned when a client exceeds the rate limit

### Common strategies: Token Bucket, Leaky Bucket, Fixed / Sliding Window
Token Bucket - Each request gets a token, refiller fills the bucket with token, if token is left in bucket then requst is processed else dropped
Leaky Bucket - Bucket gets filled with requests, like a hole in the bucket the requests are processed in queue at a fixed rate
Fixed Window counter - Timeline is divided into fix-sized time windows and assigned a counter for each window. Each request increments the counter by one. Once the counter reaches the pre-defined threshold, new requests are dropped until a new time window starts
Sliding Window Log - Keeps track of request timestamps. Timestamp data is usually kept in cache, such as sorted sets of Redis. When a new request comes in, remove all the outdated timestamps. Outdated timestamps are defined as those older than the start of the current time window. Add timestamp of the new request to the log. If the log size is the same or lower than the allowed count, a request is accepted. Otherwise, it is rejected
Sliding Window Counter - Hybrid approach that combines the fixed window counter and sliding window log

## Consistent Hashing - System Design
Consistent hashing minimizes key redistribution when servers are added or removed, making it ideal for distributed caches and load balancing
Normal hashing:
hash(key) % N [key -> id, N -> no of servers]
→ If N changes, all keys remap 
### How consistent hashing works
Hash servers and keys on a hash ring.
A key goes to the next server clockwise.
Only nearby keys move when a server changes.
### Virtual Nodes
A virtual node refers to the real node, and each server is represented by multiple virtual nodes on the ring
Improves load balance

## Hotspot
Hotspot problem happens when uneven data or traffic distribution overloads a single node, reducing system performance and reliability

### Why it happens
Poor hashing / partitioning
Skewed data (celebrity user, trending post)
Sequential IDs
Celebrities create hotspot problems because their data receives disproportionate traffic, overloading the single partition responsible for their key

### How to solve
Consistent hashing with virtual nodes
Sharding with better keys
Load balancing
Replication

## How Video Streaming Works on Scale

### Before streaming: Old way
Devices wait until the entire video is downloaded
Pros: no pauses during playback
Cons: long wait for large files, inefficient for mobile and slow connections

### Buffer
A temporary memory storage for video data
Player downloads a few seconds ahead (buffer) before or during playback

### RTSP & RTMP
RTSP (Real-Time Streaming Protocol)
Controls streaming sessions (play, pause, stop)
Often used for live video cameras

RTMP (Real-Time Messaging Protocol)
Developed by Adobe for live video + audio streaming
Transports video to servers (like YouTube Live, Twitch)

Both are protocols for delivering live streams, not full downloads

### Streaming (modern)
Video is split into small chunks (2–6 sec)
Player downloads chunks on demand
Supports adaptive bitrate → adjusts quality based on connection
Uses CDNs to deliver content at scale
Playback begins almost immediately; no need to wait for full video

### Adaptive Bitrate Streaming (ABR)
Adaptive Bitrate Streaming is a technique where video quality automatically adjusts based on network conditions and device performance.

#### How it works
Video is encoded in multiple qualities (bitrates)
Each quality is split into small chunks (segments)
Player measures:
internet speed
buffer level
device capability
Player requests the best possible chunk in real time

#### Key benefits
Smooth playback with minimal buffering
Works on slow and fast networks
Supports mobile, Wi-Fi, and fluctuating connections

#### Common protocols
HLS (HTTP Live Streaming)
MPEG-DASH

#### Example
YouTube auto quality change
Netflix adjusting resolution during playback

### M3U8
M3U8 is a playlist (manifest) file format used in video streaming, mainly with HLS (HTTP Live Streaming).
#### What it does
Tells the video player:
where video/audio chunks are
available quality levels
timing and order of playback

## System Design of UPI Payments
UPI (Unified Payments Interface) is a real-time payment system in India
Allows instant bank-to-bank transfers via mobile apps
Users can pay using Virtual Payment Address (VPA) instead of bank details

### Key Players
Customer:
Initiates a payment request via mobile app.
Authenticates using PIN or biometric.

Payment Service Provider (PSP)
Examples: Google Pay, PhonePe, Paytm
Offers the user interface and connects to the UPI network.
Handles request routing, notifications, and error handling.

Bank (Acquirer / Issuer Bank)
Issuer Bank: Customer’s bank
Acquirer Bank: Recipient’s bank
Performs actual debit/credit operations.

NPCI (National Payments Corporation of India)
Central switch for UPI transactions
Ensures interoperability between banks and PSPs
Manages settlement, routing, and compliance

## Transaction Flow
User App (PhonePe / GPay)
   ↓ (API call)
Partner PSP Bank
   ↓ (UPI API)
NPCI UPI Switch
   ↓ (debit instruction)
Payer’s Bank
   ↓
NPCI
   ↓ (credit instruction)
Payee’s Bank
   ↓
Back to PSP Bank → App notification

## System Design Behind Multi-Conference Video Calls - WebRTC vs SFU vs MCU
Multi-conference app - More than 2 people (Zoom)

### WebRTC
A real-time communication protocol stack used in browsers & apps
Enables:
Audio
Video
Data channels
Used by Zoom, Meet, Discord, etc.

### Key properties
Peer-to-peer by default
Uses UDP
Built-in:
Encryption (DTLS-SRTP)
Congestion control

### Why UDP?
Video/audio must be real-time
UDP:
No retransmissions → lower latency
Packet loss acceptable (next frame replaces it)

TCP would cause:
Head-of-line blocking
Freezing video

### P2P Connection (Basic Case)
One-to-One Call
User A ↔ User B
Direct WebRTC connection
Best quality
Lowest latency

### Mesh P2P (Multi-User)
Each user connects to every other user
For N users:
Connections = N × (N − 1) / 2

#### Disadvantages of Mesh P2P
Bandwidth explosion
Each user uploads video N−1 times
CPU overload
Encoding same video multiple times
Battery drain
Not scalable
Breaks after ~4–6 users
OK for:
1-to-1 calls
Very small group calls
Not OK for:
Zoom-like apps

### Forwarding Unit (SFU – Selective Forwarding Unit)
Instead of sending streams to everyone:
User → SFU → Other users
#### How SFU works
Each user uploads one stream
SFU:
Does NOT decode video
Just forwards streams
Clients choose which stream to receive:
Speaker view
Grid view
Low/high resolution
SFU Architecture
      A ─┐
      B ─┼──► SFU ───► All participants
      C ─┘

#### Advantages of SFU
Scales to 100s of users
Low latency
Client-side flexibility
Lower server cost vs MCU

#### Disadvantages
Client CPU usage higher
Complex client logic
No server-side video processing

Used by:
Google Meet
Zoom
Webex
Discord

### MCU (Multipoint Control Unit)
Server does everything
Users → MCU → Users
Receives all streams
Decodes + mixes + re-encodes
Sends one combined stream to each user

MCU Architecture
A ─┐
B ─┼──► MCU ───► Mixed Stream
C ─┘

#### Advantages of MCU
Very simple client
Works on low-end devices
Single stream per user

#### Disadvantages
Extremely CPU-intensive
High cost
Higher latency
Poor scalability

Used by:
Old conferencing systems
Legacy enterprise setups

### Typical Modern Flow (Zoom-like App)
Client
 → WebRTC (UDP)
 → SFU (media routing)
 → Other clients

## System Design of SFU with Mediasoup Node.js - How to build video calling application in Node.js
mediasoup is a server-side WebRTC SFU library.
Key points:
It is NOT a media server UI
It is a low-level SFU framework
You build your own:
signaling
room logic
authentication
UI
Used by:
Discord-like app

### Signaling in video calling (WebRTC / SFU / mediasoup)
The process of exchanging control information so that two peers know how to connect and exchange media

### High-Level Architecture
Client (Browser / Mobile)
   |
   |  (Signaling: WebSocket)
   |
Node.js Server
   |
   |  (C++ worker via bindings)
   |
mediasoup Worker (SFU)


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

