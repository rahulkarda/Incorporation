# HOW to Master Spring Boot | What is Spring Boot?

class OrderService {
    private PaymentService paymentService = new PaymentService(); //tightly coupled
}

3 Major problems with this code:

1. Tight Coupling - 
If you want to switch to StripePaymentService, you need to edit and recompile OrderService

2. Hard to test
You can't easily replace PaymentService with a mock for testing

3. Scattered Object Creation
Every class creates its own objects using new, spreading object lifecycle and config logic throughout the app

All these problems go away with the introduction of Dependency Injection and IOC Container (Spring)

## Spring Ecosystem
1. Spring Framework
2. Spring Boot
3. Spring Cloud
4. Spring Data
5. Spring Authentication
6. Spring Kafka
7. Spring Security

## Spring Boot
1. Auto-configuration
2. Starter Dependencies
3. Embedded Servers (Tomcat, Jetty)
4. Production Ready features (health check, metrics)

Spring Boot = Spring Framework + Auto configuration + Conventions + Tools

## Minimum Spring Knowledge
1. IOC and Dependency Injection : @Component, @Autowired, constructor injection
2. Bean management : @Configuration, @Bean
3. Spring Context : Application Context
4. Spring MVC Basics : @Controller, @RestController, @RequestMapping

## Spring Boot Topics
1. Spring Boot Auto Configuration
2. Starter Dependencies
3. Properties and YAML config
4. Spring Boot CLI
5. Spring Boot Dev Tools and Actuator
6. Error handling, validation and profiles

## What is IoC?
IoC = Inversion of Control

It is a design principle where:
The control of object creation and dependency management is transferred from your code to a container/framework

Without IoC:
OrderService → creates → PaymentService

With IoC:
Spring Container
    ↓
creates PaymentService
creates OrderService
injects PaymentService into OrderService

IoC = Principle
Dependency Injection (DI) = Implementation of IoC
Spring implements IoC using DI

## Need for IoC
IoC enables:
Loose coupling
Better testing (mocking)
Clean architecture
Maintainable code
Scalable microservices

## Dependency Injection
A dependency is:
An object that another object needs in order to function

class OrderService {
    private PaymentService paymentService;
}

Here:
OrderService depends on PaymentService
PaymentService is a dependency

Without Dependency Injection:

class OrderService {
    private PaymentService paymentService = new PaymentService();
}

Problems:
Tight coupling
Hard to test
Hard to change implementation

With Dependency Injection (Spring):
@Service
class PaymentService {}

@Service
class OrderService {

    private final PaymentService paymentService;

    public OrderService(PaymentService paymentService) {
        this.paymentService = paymentService;
    }
}
Spring:
Creates PaymentService
Creates OrderService
Injects PaymentService into OrderService

Dependency Injection is a design pattern where an object receives its dependencies from an external source instead of creating them itself

Spring’s IoC container:
Creates objects (Beans)
Injects required dependencies automatically

class Car {
    private Engine engine;

    Car(Engine engine) {
        this.engine = engine;
    }
}

## @Autowired 
@Autowired is an annotation used in Spring Framework to enable automatic dependency injection

“Inject the required dependency here.”

Spring IoC container:
Looks at the type
Finds a matching bean
Injects it automatically

Spring:
Scans components (@Component, @Service, @Repository, @Controller)
Creates beans
Injects matching beans where @Autowired is used

Matching beans = Beans in the Spring container that match the required type (and optionally name) of the dependency

## Where is @Autowired Used?

It can be used on:
Constructor (Recommended)
Field
Setter method

## Why Constructor Injection is Best
Makes dependencies mandatory
→ Object cannot be created without required dependencies

Ensures immutability
→ Dependencies can be marked final

Better for unit testing
→ Easy to create object manually using constructor

## How can you run some logic before the application starts serving requests in Spring Boot?
Use CommandLineRunner or ApplicationRunner. These run after Spring context loads but before controllers handle requests

## How to execute logic before every controller request?
Use a HandlerInterceptor

@Component
public class MyInterceptor implements HandlerInterceptor {
    @Override
    public boolean preHandle(HttpServletRequest req, HttpServletResponse res, Object handler) {
        System.out.println("Before controller");
        return true;
    }
}

## Can we run code very early in application lifecycle?
Using ApplicationListener for events like ApplicationStartingEvent or ApplicationReadyEvent

## Filter vs Interceptor
Filter: Works at web server level for all requests
Interceptor: Works at Spring MVC level for controller requests

## Bean
A Bean is an object managed by the Spring IoC container

Spring creates it, manages its lifecycle, and injects dependencies automatically
Beans are usually marked with annotations like @Component, @Service, @Repository, or @Controller

## @Bean
Used on: Methods inside a @Configuration class
Purpose: Explicitly declares a bean to the Spring container

Example:

@Configuration
public class AppConfig {

    @Bean
    public PaymentService paymentService() {
        return new PaymentService();
    }
}

## @Component / @Service / @Repository / @Controller
Used on: Classes
Purpose: Auto-detect classes via component scanning and register them as beans

Example:

@Service
public class PaymentService {
    // automatically registered as a Spring Bean
}

Method → @Bean
Class → @Component

## @PostConstruct
Runs after the bean is created and dependencies are injected, but before it’s used
Used to initialize resources or perform setup

## Bean Destruction / @PreDestroy
Runs before the bean is removed from the container (i.e., during shutdown)
Used to release resources, close connections, etc

## Auto-configuration
It means Spring Boot automatically sets up beans and configurations based on the libraries on your classpath
For example, if you include spring-boot-starter-web, Spring Boot automatically configures Tomcat, Spring MVC, and JSON converters
Benefit: You can start coding without manually writing boilerplate configurations

## Usage in Industry (Spring vs Spring Boot)
Spring: Best for large-scale, enterprise Java applications that need fine-grained control over configuration, transactions, security, and integrations (e.g., banking systems, ERP, enterprise backends)

Spring Boot: Best for microservices, cloud-native, or rapid-development applications, where minimal configuration, embedded servers, and auto-configuration help you start quickly (e.g., REST APIs, SaaS apps, microservices)

## Maven 
It is a build automation and dependency management tool for Java projects
It helps you compile code, manage libraries (dependencies), run tests, and package applications automatically
Uses a POM file (pom.xml) to define project structure, dependencies, plugins, and build instructions

Key Points:
Dependency management: Automatically downloads required libraries from Maven repositories
Standard project structure: Enforces a consistent folder layout
Build lifecycle: Clean, compile, test, package, install, deploy

## Spring Boot Application Startup Flow
1. Application Initialization
Spring Boot starts with SpringApplication.run()
It sets up the environment, reads command-line args, and prepares logging

2. Spring Application Context Creation
Spring creates the ApplicationContext (IoC container)
Scans beans, applies dependency injection, and manages the bean lifecycle

3. Auto-Configuration
Spring Boot checks which libraries are on the classpath
Automatically configures beans based on what it detects
Example: spring-boot-starter-web → configures DispatcherServlet, Tomcat, JSON converters

4. Externalized Configuration
Spring Boot loads properties from:
application.properties / application.yml
Environment variables
Command-line args
Configures beans dynamically using these values

5. Embedded Web Server Initialization
If it’s a web application, Spring Boot starts the embedded server (Tomcat/Jetty/Undertow)
The server is ready to accept HTTP requests

6. Application Startup
Spring Boot triggers @PostConstruct, InitializingBean.afterPropertiesSet(), and other bean initialization callbacks
ApplicationRunner or CommandLineRunner beans run at this stage

7. Application Ready Event
Finally, Spring Boot publishes ApplicationReadyEvent
The application is fully started and ready to serve request

## List of common Spring annotations 

@Component — Marks a class as a Spring-managed component (bean)

@Service — Specialization of @Component for service layer classes

@Repository — Specialization of @Component for data access layer

@Controller — Marks a class as a Spring MVC controller handling HTTP requests

@RestController — Combines @Controller and @ResponseBody, returns JSON responses

@Autowired — Injects dependencies automatically

@Qualifier — Used to specify which bean to inject when multiple exist

@Bean — Defines a bean method inside a configuration class

@Configuration — Marks a class as a source of bean definitions

@RequestMapping, @GetMapping, @PostMapping — Map HTTP requests to controller methods

@Value — Inject values from property files or environment variables

@ComponentScan — Tells Spring where to scan for components

@PostConstruct — Marks a method to run after bean initialization

@PreDestroy — Marks a method to run before bean destruction

@Transactional — Declares transactional boundaries

## @SpringBootApplication 
It is a convenience annotation in Spring Boot that combines three important annotations:

@Configuration — Marks the class as a source of bean definitions

@EnableAutoConfiguration — Enables Spring Boot’s auto-configuration mechanism to automatically configure your application based on the dependencies present

@ComponentScan — Enables component scanning to detect other components, configurations, and services in the package, allowing Spring to auto-wire them