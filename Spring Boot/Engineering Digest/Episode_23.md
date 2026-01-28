# Properties | YAML | How to pass command line arguments in Spring Boot application

## Spring Boot Configuration Basics
Spring Boot uses multiple sources to load configuration
These sources follow a well defined priority order

### What is Classpath
Classpath is the location where Java and Spring Boot look for resources

Includes:
Compiled classes
Libraries
Configuration files

Common Classpath Locations
src/main/resources/

### Typical files inside resources:
application.properties
application.yml
static/
templates/

## YAML in Spring Boot
YAML stands for YAML Ain’t Markup Language
Used for configuration instead of application.properties

File name
application.yml

### Why YAML
Hierarchical
Readable
Best for complex configs

### application.properties
Key value based configuration file

Example:
server.port=8081
spring.application.name=my-app
logging.level.root=INFO

Easy to read
Good for small configurations

### application.yml
YAML based configuration file
Hierarchical and structured

Example:

server:
  port: 8081

spring:
  application:
    name: my-app

logging:
  level:
    root: INFO


Better for complex configurations
Avoids repetition

### Properties vs YAML
Properties
Flat structure
Simple
Less readable for large configs

YAML
Hierarchical
Cleaner for nested configs
Indentation sensitive

## How Spring Boot Loads Configuration
Spring Boot automatically loads from classpath

classpath:/application.properties
classpath:/application.yml

No extra configuration needed

### Passing Command Line Arguments
Command line arguments override properties and YAML values

Example Command Line Argument
java -jar app.jar --server.port=9090

This overrides
server.port=8080

### Using Command Line with Maven
mvn spring-boot:run -Dspring-boot.run.arguments=--server.port=9090

### Using Command Line with Gradle
./gradlew bootRun --args='--server.port=9090'

## Order of Priority
Highest priority wins

Command line arguments
↓
Environment variables
↓
application.yml / application.properties 
↓
Default values

## Priority Rule
application.properties  >  application.yml

application.properties wins over application.yml if both define the same property
Both files are read from the same priority level
But when the same key exists in both, Spring Boot applies a defined order
So properties override YAML