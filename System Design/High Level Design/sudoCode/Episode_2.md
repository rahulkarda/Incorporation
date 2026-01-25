# Components of System Design

## Logical Entities
Data
Database
Application
Cache
Message Queues
Infra
Communication

## Tangible Entities
Text, images, videos
MongoDB, MySQL, Cassandra
Java, Golang, Python
Redis, Memcache
Kafka, RabbitMQ
AWS, GCP, Azure
APIs, RPCs, Messages

## Diagram

[ Presentation Layer ]
( Desktop / UI )
        |
        v
[ Application Layer ]
( App / Frontend Logic )
        |
        |  API Calls (HTTP/REST)
        v
[ Backend Application ]
( App / Business Logic )
        |
        |  Network / Internal Calls
        v
[ Security Layer ]
( Authentication & Authorization )
        |
        v
[ Database Layer ]
( DB / User & App Data )

## Quiz
What are the components that are absolutely necessary to build any kind of system no matter the requirement or the scale or the users
| Term      | Concept       |
| --------- | ------------- |
| Server    | Compute       |
| DB        | Storage       |
| Network   | Communication |
