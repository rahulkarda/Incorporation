# Create Spring Boot Project with Spring Initializr

1. Spring Initializr
Spring Initializr is a web-based tool or IDE plugin that helps you quickly generate a Spring Boot project with your preferred configuration, dependencies, and build setup. It creates a ready-to-run project skeleton so you don’t have to configure everything manually

2. Project Metadata
Project metadata defines the basic information about your project, which Spring Initializr asks for:
Group: Usually your organization or company (e.g., com.example)
Artifact: Project name (e.g., myapp) [It is basically the output file of your project — what gets built when you compile the project]
Name: The display name of your project
Description: Short explanation of the project
Package name: Java package structure for your code
Java version: Version of Java to use

This metadata is also used in pom.xml (Maven) or build.gradle (Gradle)

3. JAR vs WAR

JAR (Java ARchive):
A single executable file containing all your compiled classes, libraries, and resources
Spring Boot applications are usually packaged as fat/executable JARs
Can run with java -jar myapp.jar

WAR (Web Application Archive):
Traditional format for deploying to an external web server (like Apache Tomcat)
Used when you don’t want an embedded server but deploy to a servlet container
Requires a web.xml or SpringBootServletInitializer
Spring Boot makes it easy to switch between JAR and WAR

4. Dependency
A dependency is a library your project needs to compile and run. Spring Initializr allows you to choose dependencies upfront so you don’t have to manually add them later

Examples:
Spring Web
Spring Data JPA
Spring Security
MySQL Driver

Dependencies are managed by Maven or Gradle

5. Spring Web
Spring Web is a dependency in Spring Boot that allows you to:
Build REST APIs and web applications
Handle HTTP requests (GET, POST, PUT, DELETE)

Use @RestController and @RequestMapping annotations
Work with embedded servers like Tomcat
It essentially includes Spring MVC, the core web framework

6. Apache Tomcat
Tomcat is a Java web server and servlet container
Spring Boot comes with an embedded Tomcat by default
It allows you to run your web app without installing a separate server
If you package your app as a WAR, you can deploy it to an external Tomcat

7. Creating an API
An API (Application Programming Interface) exposes endpoints that clients can call

Steps to create a basic REST API in Spring Boot:

@RestController
@RequestMapping("/api")
public class MyController {

    @GetMapping("/hello")
    public String hello() {
        return "Hello World";
    }
}

@RestController → marks class as a REST API controller
@RequestMapping("/api") → base path for the API
@GetMapping("/hello") → endpoint to handle GET requests

8. Context Path
The context path is the base URL path of your Spring Boot application

By default, it is / (root)
You can change it in application.properties:

server.servlet.context-path=/myapp

If your app is running on http://localhost:8080
With the above setting, your endpoint /api/hello becomes:
http://localhost:8080/myapp/api/hello

