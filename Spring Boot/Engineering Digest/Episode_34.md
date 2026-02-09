# Mastering @PostConstruct in Spring Boot

## What is @PostConstruct
@PostConstruct is a lifecycle annotation
It marks a method that should run once, immediately after Spring creates and initializes a bean

It runs after dependency injection is done

## Where @PostConstruct Comes From

Package:
jakarta.annotation.PostConstruct

Earlier:
javax.annotation.PostConstruct

## When Exactly Does It Run
Spring bean lifecycle (simplified)
1 Bean instantiated
2 Dependencies injected
3 @PostConstruct method called 
4 Bean ready to use

## Basic Example
@Component
public class UserService {

    @PostConstruct
    public void init() {
        System.out.println("UserService initialized");
    }
}

This runs once when application starts

## Why @PostConstruct is Needed
Constructor
Object created

Dependencies may not be ready
@PostConstruct
All @Autowired fields are ready
Safe place for initialization logic

## Common Use Cases
Load cache at startup
Validate configuration
Initialize in-memory data
Warm up DB connections
Preload reference data