# Master External API Integration in Spring Boot

## What is External API Integration?
Connecting a Spring Boot application to third-party services (REST APIs) to send/receive data

Examples:
Payment gateways (Stripe, Razorpay)
Auth services (OAuth providers)
Weather, Maps, Email, SMS APIs

## Common Ways to Call External APIs

### RestTemplate (Legacy)
Blocking (synchronous)
Simple but deprecated (Spring 5+)

RestTemplate restTemplate = new RestTemplate();
ResponseEntity<String> res =
    restTemplate.getForEntity(url, String.class);

### WebClient (Recommended)
Non-blocking, reactive
Supports async & streaming
From Spring WebFlux

WebClient webClient = WebClient.create();
Mono<Response> res =
    webClient.get()
             .uri(url)
             .retrieve()
             .bodyToMono(Response.class);

### Feign Client (Declarative)
Interface-based HTTP client
Cleaner & readable
Best for microservices

@FeignClient(name = "user-api", url = "https://api.example.com")
public interface UserClient {
    @GetMapping("/users/{id}")
    User getUser(@PathVariable Long id);
}

## HTTP Methods & Status Codes
GET, POST, PUT, DELETE, PATCH

Handle responses:
200 OK
201 Created
400 Bad Request
401 Unauthorized
500 Internal Server Error

## Request & Response Mapping
DTOs for API Communication
Never expose entities directly

Map JSON → DTO

@JsonProperty("user_name")
private String userName;

## Authentication & Security
Common Auth Types:
API Key
Basic Auth
OAuth 2.0
Bearer Token (JWT)

.headers(h -> h.setBearerAuth(token))

## Error Handling
Handle API Errors Gracefully
4xx → Client errors
5xx → Server errors

.onStatus(HttpStatus::is4xxClientError, res -> ...)

Use:
Custom exceptions
Fallback responses

## Timeout, Retry & Resilience
Important Concepts:
Connection timeout
Read timeout
Retry mechanism
Circuit breaker

Tools:
Resilience4j
RetryTemplate

@Retry(name = "apiRetry")
@CircuitBreaker(name = "apiCB")

## Logging & Monitoring
Log request/response (carefully)
Correlation IDs

Use:
SLF4J / Logback
Micrometer + Prometheus

## Configuration Management
Externalize URLs & keys

external:
  api:
    base-url: https://api.example.com
    token: ${API_TOKEN}

Use:
@ConfigurationProperties
Environment variables

## Deserialization 
It is the process of converting data from a stored or transmitted format back into an object in memory

## Why deserialization is needed
Objects cannot be:
Sent over a network directly
Stored in files or databases directly

So we convert them into formats like:
JSON
XML
Binary
Bytes

They are later deserialize them back into objects

### Example
JSON → Java Object (Spring Boot)

JSON (from API request)
{
  "id": 101,
  "name": "Rahul"
}

Java class
public class User {
    private int id;
    private String name;
    // getters & setters
}

Deserialization (done automatically)
@PostMapping("/user")
public void createUser(@RequestBody User user) {
    // JSON is deserialized into User object
}

Spring uses Jackson to deserialize JSON into User