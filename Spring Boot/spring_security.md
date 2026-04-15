# Spring Security Concepts

## Setup 
Add dependency - spring-boot-starter-security
By Default - All endpoints are authenticated (A default user with generated password is created)
It also creates a session id by default in cookies

## Servlet Context Path in Spring Boot
The servlet context path is basically the base URL prefix for your entire application
http://localhost:8080/api/v1/users
Here:
/api/v1 = context path
/users = endpoint

## How to set it in Spring Boot
You can configure it in:
application.properties
server.servlet.context-path=/api/v1

/v1 = Version 1 of the API

Later you can have:
/api/v2
/api/v3
This avoids breaking existing clients when you make changes

## Security Config
application.properties

spring.security.user.name=rahul
spring.security.user.pass=pass

## Security Filter Chain
Filter chain - Design pattern to create multiple filters and use them in chain

We can create a config file WebSecurityConfig for setting up security config details
We can make all public api to permit all, admin api to have adming role then with authentication and doctor with doctor,admin role with authentication to access the api
Passwords aren't stored directly they are encoded using encoder like BCryptPasswordEncoder

## JWT
client sends username password
server validates and issues a jwt token
clients uses these token to access
if valid, server lets access if not then using refresh token it issues a new token

3 parts of token - 
header - algo,type
payload - username, issued at, expiry
signature - hash(secret key + header + payload)




