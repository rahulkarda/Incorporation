# @Transactional Annotation in Spring Boot | @Enabletransactionmanagement

## What is a Transaction
A transaction is a group of database operations that must execute as a single unit
Either all succeed Or all fail

### Why Transactions are needed
Without transactions:
Partial updates can corrupt data
Failures leave system in inconsistent state

### @Transactional Annotation
@Transactional is used to make a method execute inside a transaction
If any exception occurs
All DB operations are rolled back automatically

Example:
@Transactional
public void createOrder() {
    saveOrder();
    savePayment();
}

If savePayment() fails → saveOrder() is rolled back

### Where to use
On method
On class
On service layer mostly (best practice)

### @EnableTransactionManagement
Used to enable Spring’s annotation based transaction support
Spring Boot enables it automatically
So you usually don’t need to add it

But in pure Spring
@EnableTransactionManagement
@Configuration
public class AppConfig {}

### How Spring implements it
Spring uses AOP proxy
Method call → proxy → transaction start
Method success → commit
Method exception → rollback

### Default Rollback Rules
Rollback only on:
RuntimeException
Error

Not on checked exceptions unless configured

### Important Attributes
@Transactional(
  readOnly = true,
  propagation = Propagation.REQUIRED,
  isolation = Isolation.READ_COMMITTED,
  rollbackFor = Exception.class
)

## When MongoDB transactions work
MongoDB supports transactions only when:
Replica set is enabled
Or MongoDB Atlas is used

Standalone MongoDB → no transactions

## When MongoTransactionManager is required
You MUST configure MongoTransactionManager when:
Using MongoDB
Using @Transactional
Performing multi-document or multi-collection operations
MongoDB is a replica set

## When MongoTransactionManager is NOT required
You do NOT need it when:
Only simple CRUD operations
Single-document updates
No @Transactional usage
MongoDB provides document-level atomicity by default

### When you must configure manually
Using MongoDB
Using @Transactional
Spring Boot does NOT auto-configure MongoTransactionManager

Unlike JPA:
JpaTransactionManager → auto-configured
MongoTransactionManager → must be defined manually
So @Transactional will NOT work for MongoDB unless you define it

## PlatformTransactionManager in Spring Boot
PlatformTransactionManager is the core Spring interface that manages transactions across different technologies like
JPA
JDBC
MongoDB
Kafka
JPA Hibernate

### Why it exists
Spring gives one common abstraction for transaction handling
So @Transactional works the same for all databases

### How Spring Boot uses it
Spring Boot auto-detects the correct manager from classpath

Example:
If JPA present → JpaTransactionManager used
If Mongo present → MongoTransactionManager used

## MongoDB Transaction Error – Concise Notes
Error: Query failed with error code 20 with name 'IllegalOperation' and error message 'Transaction numbers are only allowed on a replica set member or mongos' on server localhost:27017; nested exception is com.mongodb.MongoQueryException: Query failed with error code 20 with name 'IllegalOperation' and error message 'Transaction numbers are only allowed on a replica set member or mongos' on server localhost:27017
Transaction numbers are only allowed on a replica set member or mongos

Meaning:
You are running MongoDB in standalone mode
Standalone MongoDB does NOT support transactions
Transactions work only in Replica Set or Sharded Cluster

## What is a Replica Set
A replica set is a group of MongoDB instances that keep the same data

Purpose:
High availability
Failover
Transaction support
Data safety

### Why MongoDB needs Replica Set for Transactions
Transactions use oplog
Rollback support
Consistency guarantees

Standalone MongoDB does not have these

## MongoDB Atlas 
Always runs in replica set mode
Transactions supported by default