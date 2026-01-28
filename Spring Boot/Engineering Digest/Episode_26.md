# Master Spring Boot Profiles

## What is a Spring Profile?
Spring Profiles let you run the same application with different configurations for different environments
(dev / test / prod / local)
A profile is a named logical group of configuration

Example:
dev → local development
test → CI / testing
prod → production

## Configuration files 

### application.yml
spring:
  profiles:
    active: dev

### application-dev.yml
server:
  port: 8081

spring:
  datasource:
    url: jdbc:h2:mem:devdb

### application-prod.yml
server:
  port: 8080

spring:
  datasource:
    url: jdbc:mysql://prod-db:3306/app

## Activating profiles (priority order)
### Command line (HIGHEST)
java -jar app.jar --spring.profiles.active=prod

### JVM option
-Dspring.profiles.active=prod

### Environment variable
SPRING_PROFILES_ACTIVE=prod

### application.yml (LOWEST)
spring:
  profiles:
    active: dev

## @Profile annotation (Bean-level control)
@Bean
@Profile("dev")
DataSource devDataSource() {
    return new HikariDataSource();
}

Only loads when dev profile is active

### Multiple profiles
--spring.profiles.active=dev,featureX

spring:
  profiles:
    active: dev,featureX

Use case:
Feature toggles
A/B testing

## Profile-specific YAML sections 
spring:
  profiles: dev
server:
  port: 8081
---
spring:
  profiles: prod
server:
  port: 8080

## Testing with profiles 
@SpringBootTest
@ActiveProfiles("test")
class UserServiceTest { }

Uses:
application-test.yml

Default profile
If none is set:
default
@Profile("default")

## Print the active Spring Boot profiles
public class JournalApplication {
    public static void main(String[] args) {
        ConfigurableApplicationContext context = SpringApplication.run(JournalApplication.class, args);
        ConfigurableEnvironment env = context.getEnvironment();
        System.out.println(Arrays.toString(env.getActiveProfiles()));
    }
}