# How to Use Redis in Your Spring Boot Project: Step-by-Step Tutorial

## What is Redis
Redis stands for REmote DIctionary Server
Redis is an in-memory data store used mainly for:
Caching
Fast data access
Session storage
Pub/Sub messaging
Redis stores data as key → value pairs and is extremely fast

## Why fast
Because data is stored in RAM, not on disk

## What is In-Memory
In-memory means:
Data is stored in RAM
Access time is in microseconds
Much faster than disk (DB, file system)

### Comparison:
RAM access → nanoseconds
Database access → milliseconds
That is 1000x–100000x faster

### Downside
RAM is volatile
Data is lost on restart (unless persisted)
Redis solves this using
RDB snapshots
AOF logs

## What is Cache
Cache is a temporary storage layer that stores frequently accessed data

Goal
Avoid hitting the database again and again

Example:
User profile data

DB call → slow
Cache hit → instant

## Why Cache is Needed

Without cache:
Every request hits DB
DB load increases
Latency increases
Application becomes slow

With cache:
Read-heavy APIs become fast
DB load reduces

## What is JVM Cache
JVM Cache means:
Data stored inside the application memory (heap)

Examples:
HashMap
ConcurrentHashMap
Caffeine
Guava Cache

Scope:
Only available within one JVM instance

## What is Redis Cache
Redis Cache means
Data stored in external in-memory datastore (Redis server)

Scope:
Shared across multiple application instances

## Core Difference (High Level)
JVM Cache:
Local
Fastest possible
Instance-specific

Redis:
Distributed
Slightly slower than JVM cache
Shared and scalable

## Architecture Difference
JVM Cache Flow:
Client → App Instance → JVM Memory

Redis Cache Flow:
Client → App → Redis → (optional DB)

## Redis in Spring Boot (High-Level)
Spring Boot uses:
Spring Data Redis

Key components:
RedisTemplate
StringRedisTemplate
CacheManager

Spring Boot can:
Auto connect to Redis
Serialize objects
Handle TTL automatically

## What is TTL (Time To Live)
TTL means:
How long data should live in cache

Example:
OTP valid for 5 minutes

After TTL expires:
Redis automatically deletes the key

## Basic Redis Dependency
Maven
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-data-redis</artifactId>
</dependency>

This gives you:
RedisTemplate
StringRedisTemplate
Redis repositories
Cache abstraction support

## application.yml 
spring:
  redis:
    host: localhost
    port: 6379

Optional password:
spring:
  redis:
    password: your_password

## Enable Caching
@EnableCaching
@SpringBootApplication
public class Application {
    public static void main(String[] args) {
        SpringApplication.run(Application.class, args);
    }
}

## Redis CLI commands

### Start Redis CLI
redis-cli

### SET – Store a value
Basic SET
SET name Rahul

Stores key = name, value = Rahul

SET with expiry (TTL in seconds)
SET otp 123456 EX 60

### GET – Fetch a value
GET name

Output:
"Rahul"

## Check if key exists
EXISTS name

Output:
1   # exists
0   # not exists

## Delete a key
DEL name

## Check TTL (Time To Live)
TTL otp

Output:
> 0 → seconds remaining
-1 → no expiry
-2 → key does not exist