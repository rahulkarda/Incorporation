# Spring Security in Spring Boot | @EnableWebSecurity Annotation

## Spring Security
Spring Security is a powerful and highly customizable security framework that is often used in Spring Boot applications to handle authentication and authorization

## Authentication
The process of verifying a user's identity
(e.g., username and password)

## Authorization
The process of granting or denying access to specific resources or actions based on the authenticated user's roles and permissions

## Why Spring Security
Provides a standard way to secure applications
Integrates deeply with Spring Boot
Supports multiple authentication mechanisms
Highly configurable and extensible

## Spring Security Maven Dependency
Add the following dependency to pom.xml

<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-security</artifactId>
</dependency>

## Core Concepts
Once the dependency is added, Spring Boot's auto-configuration feature will automatically apply security to the application
By default, Spring Security uses HTTP Basic Authentication

The client sends an Authorization header Authorization: Basic The server decodes the string, extracts the username and password, and verifies them. If they're correct, access is granted. Otherwise, an "Unauthorized" response is sent back
Encoding credentials are combined into a string like username:password which is then encoded using Base64

By default, all endpoints will be secured Spring Security will generate a default user with a random password that is printed in the console logs on startup
We can also configure username and password in application.properties
spring.security.user.name=user
spring.security.user.password=password

Security Filter Chain
Intercepts incoming HTTP requests
Applies security checks before reaching controllers

UserDetails
Represents the authenticated user
Contains username password roles and authorities

UserDetailsService
Loads user specific data
Used during authentication

PasswordEncoder
Used to hash and verify passwords
Common implementations include BCryptPasswordEncoder

SecurityContext
Holds authentication information for the current request

## Common Authentication Methods
Form based authentication
Basic authentication
JWT based authentication
OAuth2 and OpenID Connect

## Spring Security Configuration Explanation
This class configures security rules for a Spring Boot application using Spring Security

### Annotations
@Configuration
Marks this class as a Spring configuration class

@EnableWebSecurity
Enables Spring Security’s web security support

### Class Definition
SecurityConfig extends WebSecurityConfigurerAdapter
Allows customization of Spring Security behavior
Provides hooks to configure authentication and authorization

### configure(HttpSecurity http)
This method defines authorization rules and login behavior

### Authorization Rules
http.authorizeRequests()
Starts defining access rules for HTTP requests

.antMatchers("/hello").permitAll()
Allows public access to /hello

No authentication required

.anyRequest().authenticated()
All other endpoints require authentication

Authentication Mechanism
.and().formLogin()
Enables form-based login

Spring provides a default login page

### Request Flow Summary
Client Request
   ↓
Is URL "/hello"?
   ↓ Yes → Allow access (No login)
   ↓ No
Require authentication
   ↓
Redirect to login form

### Key Points
/hello is publicly accessible
All other endpoints are secured
Default Spring Security login page is enabled
Uses session-based authentication

## Configuration Class
@Configuration
@EnableWebSecurity
public class SecurityConfig extends WebSecurityConfigurerAdapter {

    @Override
    protected void configure(HttpSecurity http) throws Exception {
        http
            .authorizeRequests()
            .antMatchers("/hello").permitAll()
            .anyRequest().authenticated()
            .and()
            .formLogin();
    }
}

WebSecurityConfigurerAdapter is a utility class in the Spring Security framework that provides default configurations and allows customization of certain features. By extending it, you can configure and customize Spring Security for your application needs

### @EnableWebSecurity
This annotation signals Spring to enable its web security support
This is what makes your application secured
It's used in conjunction with @Configuration

## Authorization Approaches
Role based access control
Authority based access control
Method level security using annotations

Common annotations
@EnableMethodSecurity
@PreAuthorize
@PostAuthorize
@Secured

## Basic Spring Security Configuration
Create a configuration class
Define a SecurityFilterChain bean
Configure request authorization rules
Configure authentication mechanism

Typical configuration responsibilities
Disable CSRF for stateless APIs if required
Permit public endpoints
Secure protected endpoints
Configure login and logout behavior

## Default Behavior
All endpoints are secured by default
A default login form is provided
Default username is user
Password is generated at application startup

## When to Customize
Building REST APIs
Using JWT or OAuth2
Custom login pages
Role based access control
Integration with external identity providers
