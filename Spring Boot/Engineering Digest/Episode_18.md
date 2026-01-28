# Connecting Spring Boot to MongoDB Atlas

## MongoDB Atlas
MongoDB Atlas is MongoDB’s fully managed cloud database service provided by MongoDB Inc

It runs MongoDB on cloud providers like:
AWS
GCP
Azure

You do not manage servers, backups, scaling, or security manually

## Key Features of MongoDB Atlas
Managed MongoDB clusters
Automatic replica set configuration
Automatic backups
Auto scaling storage and compute
High availability
Global clusters
Built-in security (IP whitelist, TLS, IAM)
Monitoring and alerts
Supports transactions by default

## Why Atlas is Popular
No server setup
Production ready
Transactions work by default
Highly scalable
Secure by default

## Replica Set Concept
Replica set = multiple MongoDB nodes storing same data

Primary → handles writes
Secondary → replicates data
Secondary → backup

## Benefits
High availability
Failover
Transactions support

## Sharding Concept
Sharding = splitting data across multiple servers
Used when data is very large

Example:
Users 1–1M → Shard 1
Users 1M–2M → Shard 2

Benefits:
Horizontal scaling
High performance for big data

## MongoDB Atlas Architecture
Atlas usually uses:
Replica sets for availability
Sharding for scaling

## Connecting Spring Boot to MongoDB Atlas
Step 1: Create Atlas Cluster
Go to MongoDB Atlas → Create free cluster

Step 2: Create Database User
Set username and password

Step 3: Whitelist IP
Allow your IP or 0.0.0.0/0

Step 4: Get Connection String
Example:
mongodb+srv://username:password@cluster0.mongodb.net/mydb

Step 5: Add Spring Boot Dependency
spring-boot-starter-data-mongodb

Step 6: Configure application.properties
spring.data.mongodb.uri=mongodb+srv://username:password@cluster0.mongodb.net/mydb

Step 7: Create Entity
@Document(collection="users")
public class User {
    @Id
    private String id;
    private String name;
}

Step 8: Create Repository
public interface UserRepo extends MongoRepository<User, String> { }

Step 9: Use Service and Controller
Normal Spring Boot flow works

Step 10: Transactions Work Automatically
Atlas runs in replica set mode
@Transactional works directly