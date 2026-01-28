# @SpringBootApplication Internal Working | IOC Container & Dependency Injection in Spring Boot

## IOC (Inversion of Control)
IOC means:
We do not create objects 
Spring creates and manages them for us

Instead of:
Car car = new Car();

You let Spring control object creation
So control is inverted from developer → framework

## IOC Container
The IOC Container is the Spring engine that:
Creates objects (beans)
Manages their lifecycle
Injects dependencies
Destroys them when app stops

In Spring Boot, the IOC container is mainly:
ApplicationContext
It holds all Spring beans

## @Component
@Component tells Spring:
"This class should be managed by Spring IOC container"

@Component
public class Car {
}

Now Car becomes a Spring Bean
Spring will create its object automatically

## Component Scan
Spring must find those @Component classes

Component Scan means:
Spring scans packages to find classes with
@Component, @Service, @Repository, @Controller

Example:
@ComponentScan("com.example")

Spring Boot does this automatically using @SpringBootApplication
By default, Spring Boot scans only the main package and its sub-packages
If you create a package outside that structure, Spring will NOT scan it automatically

## @SpringBootApplication
This is a combination of 3 annotations:
@SpringBootApplication =
@Configuration
@EnableAutoConfiguration
@ComponentScan
It is typically placed on the main class of the application

So it:
Enables auto configuration
Enables component scanning
Marks main configuration class

This is why Spring Boot works with very little setup

| Annotation               | Purpose                                   | Example                                                                                      |
| ------------------------ | ----------------------------------------- | -------------------------------------------------------------------------------------------- |
| @Configuration           | Defines Spring config & beans             | `@Configuration class AppConfig { @Bean Engine engine(){ return new Engine(); } }`           |
| @EnableAutoConfiguration | Auto sets up Spring based on dependencies | If `spring-boot-starter-web` is present, Spring auto configures Tomcat and DispatcherServlet |
| @ComponentScan           | Finds and registers beans                 | `@ComponentScan("com.example.app")` scans and registers all `@Component` classes             |


## Dependency Injection (DI)
Dependency Injection means:
Spring injects objects into other objects automatically

Instead of:
Engine e = new Engine();
Car c = new Car(e);

Spring does it for you:

@Component
public class Car {

    @Autowired
    Engine engine;
}

Now:
Engine is created by Spring
Injected into Car automatically
This is Dependency Injection

## What is an Annotation in Java
An annotation is a label / metadata added to code to give instructions to the compiler, framework, or runtime
Example:
@Override
public String toString() { }

Here @Override tells Java:
This method is overriding a parent method

## Where Can We Use Annotations
| Place            | Example                                      |
| ---------------- | -------------------------------------------- |
| Class            | `@Component class Car {}`                    |
| Method           | `@GetMapping("/hello")`                      |
| Variable / Field | `@Autowired Engine engine;`                  |
| Constructor      | `@Autowired public Car(Engine e)`            |
| Parameter        | `public void set(@RequestParam String name)` |

## What is a Bean?
A Bean is simply:
An object managed by Spring IOC container

Not every Java object is a bean
Only objects created by Spring are beans

## How Beans Are Created
Beans are created using annotations like:
| Annotation                    | Purpose               |
| ----------------------------- | --------------------- |
| @Component                    | Generic bean          |
| @Service                      | Business logic bean   |
| @Repository                   | Database layer bean   |
| @Controller / @RestController | Web API bean          |
| @Bean                         | Method creates a bean |

## Difference: @Component vs @Bean
| @Component            | @Bean                      |
| --------------------- | -------------------------- |
| Put on class          | Put on method              |
| Spring creates object | You create object          |
| Used for your classes | Used for 3rd party classes |

## How Beans Are Used
Beans are injected using Dependency Injection:

@Autowired
Car car;

Spring gives you the Car bean

## @Autowired 
It is an annotation used for Dependency Injection
It tells Spring:
“Give me the required bean from the IOC container”
Spring finds the matching bean and injects it automatically

Example
@Component
public class Car {

    @Autowired
    Engine engine;
}

Spring creates Engine object
Spring injects it into Car
You never use new Engine()



