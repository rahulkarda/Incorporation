# A Beginner's Walkthrough to MongoDB: Key Concepts Simplified

## What is MongoDB
MongoDB is a NoSQL document database that stores data in JSON-like documents instead of tables and rows

It is used when applications need:
High scalability
Flexible data structure
Fast development
Big data handling

## NoSQL vs SQL
| SQL          | MongoDB         |
| ------------ | --------------- |
| Tables       | Collections     |
| Rows         | Documents       |
| Columns      | Fields          |
| Schema fixed | Schema flexible |


## Data Organization in MongoDB
Database
  → Collection
       → Document
            → Fields

Example document:
{
  "_id": 1,
  "name": "Rahul",
  "age": 23,
  "skills": ["Java", "Spring", "MongoDB"]
}


## Document Structure
Documents are stored in BSON (Binary JSON) format

Supports:
Strings
Numbers
Arrays
Nested objects
Dates
Booleans

Example:
{
  "address": {
    "city": "Bangalore",
    "pincode": 560001
  }
}

## Collections
A collection is a group of documents

Unlike SQL tables:
Documents inside a collection can have different fields
Schema is not strict

## CRUD Operations
Insert
db.users.insertOne({name:"Amit", age:25})

Read
db.users.find()

Update
db.users.updateOne({name:"Amit"}, {$set:{age:26}})

Delete
db.users.deleteOne({name:"Amit"})

## Querying Data
Filter:
db.users.find({age:25})

Comparison:
db.users.find({age: {$gt: 20}})

AND condition:
db.users.find({age:25, name:"Amit"})

## Indexing
Index improves search performance

Create index:
db.users.createIndex({name:1})

Types:
Single field
Compound
Text
Unique

Without index → Mongo scans full collection

## Scalability
MongoDB scales using sharding
Data is split across multiple servers

Benefits:
Handles huge data
High availability

## Replication
MongoDB uses Replica Set:
Primary node
Secondary nodes
Automatic failover

## MongoDB with Spring Boot

### Dependency
<dependency>
  <groupId>org.springframework.boot</groupId>
  <artifactId>spring-boot-starter-data-mongodb</artifactId>
</dependency>

### application.properties
Local
spring.data.mongodb.uri=mongodb://localhost:27017/journalDB

### Entity
@Document(collection="users")
public class User {

 @Id
 private String id;
 private String name;

}

### Repository
public interface UserRepository extends MongoRepository<User,String> {

   List<User> findByName(String name);
}

Spring creates query automatically

### Controller
@RestController
@RequestMapping("/users")
public class UserController {

 @Autowired
 private UserRepository repo;

 @PostMapping
 public User save(@RequestBody User u){
   return repo.save(u);
 }

 @GetMapping
 public List<User> getAll(){
   return repo.findAll();
 }
}

## MySQL vs MongoDB using real examples

### Basic Structure Comparison
| MySQL    | MongoDB    |
| -------- | ---------- |
| Database | Database   |
| Table    | Collection |
| Row      | Document   |
| Column   | Field      |

### MySQL Example
Table: users
| id | name  | age | city   |
| -- | ----- | --- | ------ |
| 1  | Rahul | 23  | Bhopal |
| 2  | Amit  | 25  | Delhi  |
Each row must follow same structure

### MongoDB Example
Collection: users
{ "id":1, "name":"Rahul", "age":23, "city":"Bhopal" }
{ "id":2, "name":"Amit", "age":25 }
Second document has no city → still valid

## Schema Difference
| MySQL                 | MongoDB              |
| --------------------- | -------------------- |
| Fixed schema          | Flexible schema      |
| All rows same columns | Documents can differ |

## Nested Data Example
MySQL
You need multiple tables:
orders table
order_items table

MongoDB
{
  "orderId":1,
  "items":[
     {"name":"Pen","price":10},
     {"name":"Book","price":50}
  ]
}
One document stores everything

### Query Example
MySQL
SELECT * FROM users WHERE age > 23;

MongoDB
db.users.find({age:{$gt:23}})

## Scalability
| MySQL            | MongoDB            |
| ---------------- | ------------------ |
| Vertical scaling | Horizontal scaling |
| Hard to shard    | Built-in sharding  |


