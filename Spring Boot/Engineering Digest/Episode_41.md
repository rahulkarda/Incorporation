# What is Kafka ? How to use Confluent Kafka in Spring Boot Application?

## Kafka Introduction
Kafka is open source distributed event streaming platform
Kafka is designed to handle data that is constantly being generated and needs to be processed as it comes in, without delays
Kafka is basically a high-performance messaging system used to send, store, and process huge amounts of data/events in real-time
Think of Kafka as a real-time event pipeline between services

Example:
User places order → event generated "OrderCreated"
Inventory service consumes it → updates stock
Payment service consumes it → starts payment
Notification service consumes it → sends SMS/email

Instead of services calling each other directly, they just publish events to Kafka

## What is Apache Kafka?
Apache Kafka is a distributed event streaming platform used for:

Real-time data streaming
Microservices communication (event-driven architecture)
Logging & monitoring pipelines
Data pipelines (Kafka → Spark → DB)
Decoupling systems (producer doesn’t care who consumes)

## Kafka Ecosystem

### Kafka Producer
Producer = message sender
It is any application/service that publishes events/messages into Kafka

Example:
Order Service sends "OrderCreated"
Payment Service sends "PaymentSuccess"

Producer writes data into a Kafka topic inside the cluster

### Kafka Cluster
This is the actual Kafka system (group of servers)
Each KB1, KB2, KB3, KB4 represents a Kafka Broker
Kafka Broker = Kafka server machine

A Kafka cluster usually has multiple brokers for:
scalability
fault tolerance
load balancing

So Kafka Cluster = multiple brokers working together

### Kafka Consumer 
Consumer = message receiver

It is any service/application that subscribes to Kafka topics and reads events

Example:
Inventory service consumes "OrderCreated"
Notification service consumes "OrderCreated"

Consumer reads from Kafka and processes the message

### Zookeeper 
Zookeeper is used for Kafka cluster coordination (old Kafka architecture)

It helps Kafka to manage:
broker metadata
leader election (which broker is leader for partition)
cluster state management

Important:
Modern Kafka (Kafka 2.8+ and Kafka 3+) is moving away from Zookeeper using KRaft mode

So now:
Old Kafka → uses Zookeeper
New Kafka → uses KRaft (Kafka internal metadata management)

### Kafka Connect 
Kafka Connect is used when you want Kafka to integrate with external systems without writing code

It works using:

1. Source Connector
Source = External System → Kafka

Example:
MySQL → Kafka
MongoDB → Kafka
File system → Kafka

So it pulls data from outside and pushes into Kafka topics

2. Sink Connector
Sink = Kafka → External System

Example:
Kafka → Elasticsearch
Kafka → PostgreSQL
Kafka → S3 bucket

So it takes Kafka messages and stores them elsewhere

### Kafka Streams 
Kafka Streams is a Java library used to process Kafka messages in real time

It is used for:
filtering events
transformations
aggregations
joining streams
real-time analytics

Example:
Read events from order-topic
Filter only DELIVERED
Write to delivered-orders-topic

So Kafka Streams = processing layer on top of Kafka
Main benefit: No custom producer/consumer needed

## Kafka Concepts
1. Producer
A producer is an application/service that sends messages to Kafka

Example: Order Service sends OrderCreated event

2. Consumer
A consumer is an application/service that reads messages from Kafka

Example: Payment Service reads OrderCreated

3. Topic
A topic is like a channel or category

Example:
order-topic
payment-topic
user-events

4. Partition
Each topic is divided into partitions for scalability

More partitions = more parallelism

5. Broker
Kafka server is called a broker

A Kafka cluster = multiple brokers

6. Consumer Group
If multiple consumers read the same topic, Kafka can balance partitions between them
This is how Kafka supports scaling consumers

## Why Kafka is powerful?
High Throughput:
Handles millions of messages/sec

Fault Tolerant:
Data replicated across brokers

Scalable:
Add brokers, add partitions

Durable Storage:
Messages are stored for a configured time (even if no consumer reads them)

## What is Confluent Kafka?
Confluent Kafka is basically:
Apache Kafka + enterprise tools + managed cloud + better UI

Confluent provides:
Confluent Cloud (managed Kafka)
Schema Registry (very important)
Kafka Connect (plug & play connectors)
Control Center UI
Better monitoring/security

So Confluent = Kafka ecosystem made easier

## How to use Confluent Kafka in Spring Boot Application

We’ll implement:
Producer → sends message
Consumer → listens and processes message

### Step 1: Create Confluent Kafka Cluster
Go to Confluent Cloud:
Create Kafka cluster
Create Topic (example: order-topic)

Get credentials:
bootstrap.servers
apiKey
apiSecret

### Step 2: Add Maven Dependencies
In pom.xml:

<dependency>
    <groupId>org.springframework.kafka</groupId>
    <artifactId>spring-kafka</artifactId>
</dependency>

### Step 3: Configure Confluent Kafka in application.yml
spring:
  kafka:
    bootstrap-servers: pkc-xxxxx.ap-south-1.aws.confluent.cloud:9092

    properties:
      security.protocol: SASL_SSL
      sasl.mechanism: PLAIN
      sasl.jaas.config: org.apache.kafka.common.security.plain.PlainLoginModule required username="API_KEY" password="API_SECRET";

    consumer:
      group-id: order-group
      auto-offset-reset: earliest

    producer:
      key-serializer: org.apache.kafka.common.serialization.StringSerializer
      value-serializer: org.apache.kafka.common.serialization.StringSerializer

    consumer:
      key-deserializer: org.apache.kafka.common.serialization.StringDeserializer
      value-deserializer: org.apache.kafka.common.serialization.StringDeserializer


Replace API_KEY and API_SECRET

### Step 4: Create Kafka Producer (Publisher)
@Service
public class OrderProducer {

    private final KafkaTemplate<String, String> kafkaTemplate;

    public OrderProducer(KafkaTemplate<String, String> kafkaTemplate) {
        this.kafkaTemplate = kafkaTemplate;
    }

    public void sendOrderEvent(String message) {
        kafkaTemplate.send("order-topic", message);
        System.out.println("Sent message: " + message);
    }
}

### Step 5: Create Kafka Consumer (Listener)
@Service
public class OrderConsumer {

    @KafkaListener(topics = "order-topic", groupId = "order-group")
    public void consume(String message) {
        System.out.println("Received message: " + message);
    }
}

Now whenever a message comes into order-topic, this method runs automatically

### Step 6: Test using REST API
Create a controller:

@RestController
@RequestMapping("/orders")
public class OrderController {

    private final OrderProducer orderProducer;

    public OrderController(OrderProducer orderProducer) {
        this.orderProducer = orderProducer;
    }

    @PostMapping("/send")
    public String send(@RequestParam String msg) {
        orderProducer.sendOrderEvent(msg);
        return "Message sent to Kafka: " + msg;
    }
}

Test API:
POST http://localhost:8080/orders/send?msg=orderCreated123

Producer sends → Kafka stores → Consumer receives

### Kafka Flow in Spring Boot
Producer Side:
Controller → KafkaTemplate → Kafka Topic

Consumer Side:
Kafka Topic → @KafkaListener → Consumer service