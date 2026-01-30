# Mastering @Value in Spring Boot : Property Injection

## What is @Value?
@Value is a Spring annotation used to inject values into beans from:
application.properties
application.yml
Environment variables
System properties
Inline expressions (SpEL)

@Value injects external configuration into your Spring beans

## Basic Usage
application.properties
app.name=OrderService
app.timeout=5000

Injecting values
@Component
public class AppConfig {

    @Value("${app.name}")
    private String appName;

    @Value("${app.timeout}")
    private int timeout;
}

Spring resolves the property and injects it at runtime

## Using Default Values 
Prevents app startup failure if property is missing

@Value("${app.region:IN}")
private String region;

If app.region is not defined, value = "IN"

## Injecting Environment Variables
@Value("${JAVA_HOME}")
private String javaHome;

Works with:
OS env variables
Docker env vars
Kubernetes config