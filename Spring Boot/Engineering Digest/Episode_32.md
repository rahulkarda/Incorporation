# @component vs @service in Spring Boot

## @Component vs @Service in Spring Boot
There is NO functional difference at runtime

Both:
Create Spring beans
Are detected via component scanning
Are managed by the Spring container
Behave the same technically

## Why do both exist?
Semantics + readability + architecture
Spring uses stereotype annotations to express intent

## @Component (Generic Bean)
This is a Spring-managed component, but I’m not saying what kind

When to use:
Utility classes
Helpers
Adapters
Validators
Mappers

Example
@Component
public class JwtUtil {
    public String generateToken() {
        return "token";
    }
}

## @Service (Business Logic Layer)
This class contains business logic

When to use:
Service layer
Domain logic
Orchestration between repositories and APIs

Example
@Service
public class OrderService {

    public void placeOrder() {
        // business rules
        // validations
        // transactions
    }
}

## What @Service Gives You Extra (Conceptually)
Although runtime behavior is same, Spring treats it specially in some contexts:
Better readability
Instantly tells reviewers: this is business logic

### AOP & Transactions (Best Practice)
@Service
@Transactional
public class PaymentService {
    public void pay() {}
}

Transactions are semantically correct on services, not components

## Relationship Between Annotations 
@Component
   ↑
@Service
@Repository
@Controller
@RestController

@Service is a specialization of @Component