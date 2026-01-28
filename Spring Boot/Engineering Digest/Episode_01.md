# What is Spring Boot

Spring Boot is a framework for building applications in Java programming language
Makes it easy to create stand-alone, production-grade Spring based applications that you can just run

Spring Boot is built on top of the Spring framework to create stand-alone RESTful web applications with very minimal configuration and there is no need of external servers to run the application because it has embedded servers like Tomcat and Jetty etc.

Spring Boot framework is independent
It creates executable spring applications that are production-grade

## Features of Spring Boot
Auto-configuration - Spring Boot automatically configures dependencies by using @EnableAutoconfiguration annotation and reduces boilerplate code
Spring Boot Starter POM - These Starter POMs are pre-configured dependencies for functions like database, security, maven configuration etc
Spring Boot CLI (Command Line Interface) - This command line tool is generally for managing dependencies, creating projects and running the applications
Actuator - Spring Boot Actuator provides health check, metrics and monitors the endpoints of the application. It also simplifies the troubleshooting management
Embedded Servers - Spring Boot contains embedded servers like Tomcat and Jetty for quick application run. No need of external servers

## Advantages
Easy to use: The majority of the boilerplate code required to create a Spring application is reduced by Spring Boot
Rapid Development: Spring Boot's opinionated approach and auto-configuration enable developers to quickly develop apps without the need for time-consuming setup, cutting down on development time
Scalable: Spring Boot apps are intended to be scalable. This implies they may be simply scaled up or down to match your application's needs
Production-ready: Metrics, health checks, and externalized configuration are just a few of the features that Spring Boot includes and are designed for use in production environment

## Key Components of Spring Boot
Spring Boot starters
Auto-configuration
Spring Boot Actuator
Spring Boot CLI
Embedded Servers

## Spring Boot over Spring
Spring Boot simplifies Spring by automatically configuring and creating the application context, removing the need for manual setup and boilerplate configuration
Application Context is Spring’s IoC container that manages beans, configurations, and dependency injection
Application Context = Brain of a Spring application

##  How does a spring application get started
A Spring application gets started by calling the main() method with @SpringBootApplication annotation in the SpringApplication class. This method takes a SpringApplicationBuilder object as a parameter, which is used to configure the application

Once the SpringApplication object is created, the run() method is called
Once the application context is initialized, the run() method starts the application's embedded web server

Example:
import org.springframework.boot.SpringApplication; 
import org.springframework.boot.autoconfigure.SpringBootApplication;
@SpringBootApplication
public class MyApplication 
{ 
  public static void main(String[] args) {
    SpringApplication.run(MyApplication.class, args);
  }
}




