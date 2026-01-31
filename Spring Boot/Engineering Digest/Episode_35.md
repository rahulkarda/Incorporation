# Mastering MongoTemplate, Criteria, and Query in Spring Boot MongoDB

## What is MongoTemplate?
MongoTemplate is a low-level, powerful API provided by Spring Data MongoDB to interact with MongoDB programmatically

Think of it as:
JDBC Template → but for MongoDB

### When to use MongoTemplate
Complex queries
Dynamic filters
Aggregations
Partial updates
Fine-grained control (beyond repositories)

### When NOT to use
Simple CRUD → MongoRepository is enough

### Basic Setup
Dependency
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-data-mongodb</artifactId>
</dependency>

Configuration (application.yml)
spring:
  data:
    mongodb:
      uri: mongodb://localhost:27017/testdb

### Injecting MongoTemplate
@Autowired
private MongoTemplate mongoTemplate;

## What is Query?
Query represents what you want to fetch/update/delete

It contains:
Filters (Criteria)
Sorting
Pagination
Field projection

Query query = new Query();

## What is Criteria?
Criteria defines conditions (filters)

Think of it as:
WHERE clause in SQL

Criteria criteria = Criteria.where("age").gt(25);

## Simple Find Query
Find all users
List<User> users = mongoTemplate.findAll(User.class);

Find by field
Query query = new Query();
query.addCriteria(Criteria.where("name").is("Rahul"));

List<User> users = mongoTemplate.find(query, User.class);

## Multiple Conditions (AND)
Query query = new Query();
query.addCriteria(
    Criteria.where("age").gt(25)
            .and("city").is("Bangalore")
);

List<User> users = mongoTemplate.find(query, User.class);

## Sorting
Query query = new Query();
query.with(Sort.by(Sort.Direction.DESC, "createdAt"));

List<User> users = mongoTemplate.find(query, User.class);

## Pagination
Query query = new Query();
query.skip(10).limit(5);

List<User> users = mongoTemplate.find(query, User.class);

## Field Projection (Select specific fields)
Query query = new Query();
query.fields().include("name").include("email");

List<User> users = mongoTemplate.find(query, User.class);

## Count Query
Query query = new Query(Criteria.where("active").is(true));
long count = mongoTemplate.count(query, User.class);