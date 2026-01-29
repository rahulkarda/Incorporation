# Mastering Logging in Spring Boot: A Complete Guide, from Logback to SLF4J

## Logging
Logging is an essential aspect of application development that allows developers to monitor and troubleshoot their applications

## Spring Boot Logging Frameworks
Spring Boot supports various logging frameworks, such as Logback, Log4j2, and Java Util Logging (JUL)

### Logback
A popular logging framework that serves as the default in many Spring Boot applications
It offers a flexible configuration and good performance

### Log4j2
Another widely used logging framework with features such as asynchronous logging and support for various output formats

### Java Util Logging (JUL)
The default logging framework included in the Java Standard Edition
While it's less feature-rich than some third-party frameworks, it is straightforward and is part of the Java platform

The default configuration is embedded within the Spring Boot libraries, and it may not be visible in your project’s source code

If you want to customize the logging configuration, you can create your own logback-spring.xml or logback.xml file in the src/main/resources directory
When Spring Boot detects this file in your project, it will use it instead of the default configuration

## Logging Levels
Logging levels help in categorizing log statements based on their severity
The common logging levels are:
TRACE
DEBUG
INFO
WARN
ERROR

We can set the desired logging level for specific packages or classes allowing them to control the amount of information logged at runtime
By default, logging is enabled for:
INFO
WARN
ERROR

Spring Boot handles logging configuration, but annotations like @Slf4j and @Log4j2 are provided by Lombok to reduce boilerplate by auto-generating logger instances

## SLF4J 
SLF4J = Simple Logging Facade for Java
It’s a logging abstraction, not a logger itself
SLF4J provides a common API for logging, so your code doesn’t depend on a specific logging framework

Your app talks to SLF4J, and SLF4J forwards logs to a real logger like:
Logback (most common with Spring Boot)
Log4j2
java.util.logging (JUL)

### Normal (Manual way)
You explicitly create a Logger object

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class OrderService {

    private static final Logger log =
            LoggerFactory.getLogger(OrderService.class);

    public void createOrder() {
        log.info("Order created");
        log.debug("Debug info");
        log.error("Error occurred");
    }
}

Pros:
No extra dependencies
Explicit and clear
Works everywhere (pure Java)

Cons:
Boilerplate code
Repetitive in every class

### SLF4J with Annotation (Lombok way)
Using Lombok annotations to auto-generate the logger

Dependency
<dependency>
  <groupId>org.projectlombok</groupId>
  <artifactId>lombok</artifactId>
  <scope>provided</scope>
</dependency>


import lombok.extern.slf4j.Slf4j;

@Slf4j
public class OrderService {

    public void createOrder() {
        log.info("Order created");
        log.debug("Debug info");
        log.error("Error occurred");
    }
}

## Logging in YAML files
Spring Boot allows us to configure logging using properties or YAML files

logging:
  level:
    net:
      engineeringdigest:
        journalApp: DEBUG

logging:
  level:
    root: ERROR

root → the default logger for the entire application
ERROR → only logs with level ERROR (and higher) will be printed

### Log levels order (low → high)
TRACE
DEBUG
INFO
WARN
ERROR

So with root: ERROR
TRACE, DEBUG, INFO, WARN → not shown
ERROR → shown

You can override the root level for specific packages

Example:
logging:
  level:
    root: ERROR
    net.engineeringdigest.journalApp: DEBUG

Result:
Entire app → logs only ERROR
journalApp package → logs DEBUG, INFO, WARN, ERROR

### Disable Logging
logging:
  level:
    root: OFF

Disables ALL logging for the entire application

## Logback Configuration 
<configuration>
    <!-- Appender and Logger configurations go here -->
</configuration>

<configuration> is the root element of logback.xml
All Logback settings (appenders, loggers, root logger, patterns, etc.) must be inside this tag

## Logback Rolling File Appender (Size & Time Based Rotation)
This Logback configuration writes logs to a file and automatically rolls (rotates) the log file based on file size and time, while keeping only a limited history to save disk space

<appender name="myFileAppender"
          class="ch.qos.logback.core.rolling.RollingFileAppender">

    <file>journalApp.log</file>

    <rollingPolicy
        class="ch.qos.logback.core.rolling.SizeAndTimeBasedRollingPolicy">

        <!-- Roll file when it reaches 10MB -->
        <maxFileSize>10MB</maxFileSize>

        <!-- Keep last 10 log files -->
        <maxHistory>10</maxHistory>

        <!-- Rolled file naming pattern -->
        <fileNamePattern>
            journalApp.%d{yyyy-MM-dd}.%i.log
        </fileNamePattern>

    </rollingPolicy>

    <encoder>
        <pattern>
            %d{yy-MM-dd HH:mm:ss.SSS} [%thread] %-5level %logger{36} - %msg%n
        </pattern>
    </encoder>

</appender>

What’s happening here:
RollingFileAppender → writes logs to a file
SizeAndTimeBasedRollingPolicy → rotates logs when:
file size reaches 10MB
and based on time
maxHistory = 10 → keeps only the last 10 rolled files
encoder + pattern → controls log format (timestamp, thread, level, logger, message)
journalApp.log → active log file name