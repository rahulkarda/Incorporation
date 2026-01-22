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

Basic Authentication, by its design, is stateless
When you log in with Spring Security, it manages your authentication across multiple requests, despite HTTP being stateless
Session Creation: After successful authentication, an HTTP session is formed. Your authentication details are stored in this session
Session Cookie: A JSESSIONID cookie is sent to your browser, which gets sent back with subsequent requests, helping the server recognize your session
SecurityContext: Using the JSESSIONID, Spring Security fetches your authentication details for each request
Session Timeout: Sessions have a limited life. If you're inactive past this limit, you're logged out
Logout: When logging out, your session ends, and the related cookie is removed.
Remember-Me: Spring Security can remember you even after the session ends using a different persistent cookie (typically have a longer lifespan)
In essence, Spring Security leverages sessions and cookies, mainly JSESSIONID, to ensure you remain authenticated across requests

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

WebSecurityConfigurerAdapter is a utility class in the Spring Security framework that provides default configurations and allows customization of certain features
By extending it, you can configure and customize Spring Security for your application needs
WebSecurityConfigurerAdapter was deprecated to move Spring Security from inheritance-based configuration to explicit, component-based configuration using SecurityFilterChain beans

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

Spring Security provides an in-built controller that handles the /login path
This controller is responsible for rendering the default login form when a GET request is made to /login

By default, Spring Security also provides logout functionality
When .logout() is configured, a POST request to /logout will log the user out and invalidate their session

### Key Points
/hello is publicly accessible
All other endpoints are secured
Default Spring Security login page is enabled
Uses session-based authentication

## New way (Recommended)
Use SecurityFilterChain bean

@Configuration
@EnableWebSecurity
public class SecurityConfig {

    @Bean
    public SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {
        http
            .authorizeHttpRequests(auth -> auth
                .requestMatchers("/public").permitAll()
                .anyRequest().authenticated()
            )
            .httpBasic();

        return http.build();
    }
}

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

## Steps for implementing authentication and authorization using Spring Security with MongoDB
Build a custom user-based authentication system by creating the following:
A User entity to represent the user data model
A repository UserRepository to interact with MongoDB
UserDetailsService implementation to fetch user details
A configuration SecurityConfig to integrate everything with Spring Security

## CSRF
CSRF (Cross-Site Request Forgery) is a security vulnerability where a malicious website can trick a user's browser into performing unwanted actions on another site where the user is authenticated
For example, if a user is logged into a banking app, a CSRF attack could make the browser send a money transfer request without the user knowing

### What http.csrf().disable() does
By default, Spring Security enables CSRF protection for HTTP requests that can change state (like POST, PUT, DELETE)
http.csrf().disable() turns off CSRF protection entirely

This is sometimes done for:
Stateless APIs (like REST APIs) that use JWT tokens for authentication instead of cookies
Simplifying development/testing environments

