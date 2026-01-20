# Mastering Project Lombok in Java

## What is Lombok
Lombok is a Java library that reduces boilerplate code by generating common methods at compile time using annotations
It improves readability productivity and maintainability
Lombok uses annotation processing to generate bytecode for common methods at compile time and injects them into the compiled class files

## Why Lombok is important in Spring Boot
Spring Boot models entities DTOs and config classes which need many getters setters constructors and builders
Lombok removes that repetition

## Most important Lombok annotations
@Getter @Setter
Generates getters and setters for fields

@ToString
Generates toString method

@EqualsAndHashCode
Generates equals and hashCode

@NoArgsConstructor
Generates no argument constructor

@AllArgsConstructor
Generates constructor with all fields

@RequiredArgsConstructor
Generates constructor for final and @NonNull fields

@Data
Shortcut for Getter Setter ToString EqualsAndHashCode RequiredArgsConstructor

@Builder
Implements builder pattern

@Value
Immutable class version of @Data

@Slf4j
Creates logger instance automatically

@SneakyThrows
Allows checked exceptions without declaring

@NonNull
Adds null check

Lombok in Spring Boot layers
Entity
@Data
@Entity
public class User {
    @Id
    private Long id
    private String name
}

DTO
@Builder
@Data
public class UserDTO {
    private Long id
    private String name
}

Service
@Slf4j
@Service
public class UserService {
    public void process() {
        log.info("Processing user")
    }
}

## Lombok vs Traditional Java
Without Lombok
Getters setters constructors toString equals hashCode manually

With Lombok
One annotation handles everything

## Lombok best practices
Use @Data carefully on Entities
Prefer @Getter @Setter instead of @Data in production entities

Avoid @SneakyThrows in business logic
Use @Builder for DTOs and response models
Use @RequiredArgsConstructor for dependency injection

@RequiredArgsConstructor
@Service
public class UserService {
    private final UserRepository repo
}

## Add Lombok to your project
Include the following dependency in your build configuration:

Maven
<dependency>
    <groupId>org.projectlombok</groupId>
    <artifactId>lombok</artifactId>
    <version>1.18.34</version>
    <scope>provided</scope>
</dependency>

## @Data annotation in Lombok
@Data is a shortcut annotation that generates multiple things automatically for a class
@Data - Equivalent to @Getter @Setter @RequiredArgsConstructor @ToString @EqualsAndHashCode

What @Data generates
For all fields in the class, Lombok creates:
Getters for all fields
Setters for all non-final fields
toString()
equals() and hashCode()
Required arguments constructor (for final and @NonNull fields)

### When to use @Data
Best for:
DTO
Request / Response objects
Simple POJOs