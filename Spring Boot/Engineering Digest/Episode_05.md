# What is Maven in Java | How Maven Works with Java & Spring Boot: Step-by-Step Explanation

## Maven 
1. What is Maven in Java
Maven is a build automation and project management tool for Java projects
It manages dependencies, builds projects, runs tests, and packages your code into JAR/WAR files

Maven uses POM (Project Object Model) — an XML file named pom.xml — to define:
Project metadata (group, artifact, version)
Dependencies (libraries your project needs)
Build instructions
Plugins for extra functionality (e.g., Spring Boot plugin)

Key Advantages:
Automatic dependency management
Standardized project structure
Easy build, test, and deployment
Integration with IDE and CI/CD pipelines

2. How Maven Works with Java

### Project Setup
You define metadata and dependencies in pom.xml

Example:
<project>
  <modelVersion>4.0.0</modelVersion>
  <groupId>com.example</groupId>
  <artifactId>myapp</artifactId>
  <version>1.0.0</version>

  <dependencies>
    <dependency>
      <groupId>org.springframework.boot</groupId>
      <artifactId>spring-boot-starter-web</artifactId>
      <version>3.2.0</version>
    </dependency>
  </dependencies>
</project>


### Dependency Management
Maven downloads required libraries from central repositories
Stores them in local repository (~/.m2/repository)

### Compilation
Maven compiles Java source code:
mvn compile

### Testing
Runs unit tests automatically with:
mvn test

### Packaging
Packages code into a JAR/WAR:
mvn package

### Installation
Installs the artifact to the local Maven repository for reuse:
mvn install

### Execution
For Spring Boot, you can directly run the app without packaging:
mvn spring-boot:run

3. How Maven Works with Spring Boot
Spring Boot Starter Dependencies:
Simplifies adding features like web, data, security
Example: spring-boot-starter-web includes Spring MVC + embedded Tomcat + Jackson JSON

Spring Boot Plugin in Maven:
Automatically builds executable JAR/WAR
Handles embedded server, so you don’t need to install Tomcat separately

### Typical Workflow for Spring Boot with Maven:
mvn clean               # clean old build files
mvn compile             # compile source code
mvn test                # run unit tests
mvn package             # build jar/war file
mvn spring-boot:run     # run Spring Boot application


### Directory Structure (standard for Maven + Spring Boot):
myapp/
 ├─ src/main/java       # Java source files
 ├─ src/main/resources  # Application config files
 ├─ src/test/java       # Test files
 └─ pom.xml             # Project metadata & dependencies

## Maven Build Lifecycle

1. What is Maven Build Lifecycle?
Maven build lifecycle is the sequence of steps (phases) Maven executes to build and deploy a project
Each lifecycle has phases, and each phase can have goals (specific tasks)

Maven has 3 built-in lifecycles:
| Lifecycle | Purpose                                                                  |
| --------  | ------------------------------------------------------------------------ |
| default   | Handles project deployment (compile, test, package, install, deploy)     |
| clean     | Cleans old build files before building                                   |
| site      | Generates project documentation and reports                              |

2. Maven Default Lifecycle Phases
The default lifecycle is most commonly used for building Java/Spring Boot apps. Key phases:
| Phase        | Description                                                             |
| ------------ | ----------------------------------------------------------------------- |
| validate     | Checks if project is correct and all info is available                  |
| compile      | Compiles Java source code (`src/main/java`)                             |
| test-compile | Compiles test code (`src/test/java`)                                    |
| test         | Runs unit tests using frameworks like JUnit                             |
| package      | Packages compiled code into JAR or WAR                                  |
| verify       | Runs any checks to verify package is valid                              |
| install      | Installs the package to local Maven repository (`~/.m2/repository`)     |
| deploy       | Copies the final package to a remote repository for sharing with others |

## Running a JAR File
The command to run a JAR file is:
java -jar <filename>.jar

Example:
java -jar myapp-1.0.0.jar

java → Java runtime
-jar → tells Java to run a JAR file
myapp-1.0.0.jar → the JAR file to execute

## What is .m2?
.m2 is a hidden folder in your home directory (on Linux/macOS: ~/.m2, on Windows: C:\Users\<username>\.m2)
It is the local Maven repository where Maven stores:
Downloaded dependencies (JAR files from Maven Central or other repositories)
Installed artifacts from your own projects (mvn install)
Configuration files like settings.xml
