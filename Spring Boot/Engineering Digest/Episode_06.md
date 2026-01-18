# Structure of Spring Boot Application | What's Inside Your Spring Boot App

## Structure of Spring Boot Application

### Typical Directory Structure
When you generate a Spring Boot project (via Spring Initializr), it usually looks like this:
myapp/
 ├─ mvnw                  # Maven wrapper script (Linux/Mac)
 ├─ mvnw.cmd              # Maven wrapper script (Windows)
 ├─ pom.xml               # Project metadata & dependencies
 ├─ src/
 │   ├─ main/
 │   │   ├─ java/
 │   │   │   └─ com/example/myapp/  # Your Java packages & classes
 │   │   │       └─ MyApplication.java  # Main class with @SpringBootApplication
 │   │   └─ resources/
 │   │       ├─ application.properties  # Config file
 │   │       └─ static/                 # Static resources (CSS, JS, images)
 │   │       └─ templates/              # Templates (Thymeleaf, JSP, etc.)
 │   └─ test/
 │       └─ java/
 │           └─ com/example/myapp/      # Test classes
 └─ .mvn/                # Maven wrapper files

### Key Files & Folders Explained
1. pom.xml / build.gradle
Contains project metadata (group, artifact, version)
Lists dependencies (Spring Web, Spring Data JPA, etc.)
Defines build plugins (e.g., Spring Boot Maven plugin)

2. src/main/java
Your application source code
Main class with @SpringBootApplication → entry point
@SpringBootApplication

public class MyApplication {
    public static void main(String[] args) {
        SpringApplication.run(MyApplication.class, args);
    }
}

3. src/main/resources
application.properties / application.yml → app configuration
static/ → static assets (JS, CSS, images)
templates/ → HTML templates for server-side rendering

4. src/test/java
Contains unit tests and integration tests

5. .mvn/ & mvnw/mvnw.cmd
Maven wrapper → ensures your project builds with the correct Maven version

## Inside the Spring Boot App
Dependencies → External libraries you include in pom.xml
Embedded Server → Tomcat, Jetty, or Undertow (for web apps)
Configurations → Properties, profiles, YAML files
Controllers → REST APIs (@RestController)
Services / Components → Business logic (@Service, @Component)
Repositories → Data access layer (@Repository)
Tests → Unit & integration tests
Static & Templates → UI resources

## How It Runs
Maven compiles code and packages it as a JAR/WAR
Embedded Tomcat starts automatically (for web apps)
Spring Boot scans packages for beans (@Component, @Service, @Controller)
Application runs and serves APIs or web pages

## Normal JAR vs FAT JAR
Normal JAR
Contains only your project classes
Dependencies are not included → must be provided separately
Smaller in size
Traditional Java projects

Fat JAR (Uber JAR)
Contains your project + all dependencies
Spring Boot creates this by default
Larger but standalone → run with java -jar

.jar.original = Normal JAR (project classes only)
.jar = Fat JAR (standalone executable with dependencies)