# Users of Spring Boot versions other than the one covered in the lectures

## Spring Security 6 Config Class:
package net.engineeringdigest.journalApp.config;

import net.engineeringdigest.journalApp.service.UserDetailsServiceImpl;
import org.springframework.beans.factory.annotation.Autowired;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.Customizer;
import org.springframework.security.config.annotation.authentication.builders.AuthenticationManagerBuilder;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configurers.AbstractHttpConfigurer;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;

@Configuration
@EnableWebSecurity
public class SpringSecurity {

    @Autowired
    private UserDetailsServiceImpl userDetailsService;

    @Bean
    public SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {

        return http.authorizeHttpRequests(request -> request
                        .requestMatchers("/public/**").permitAll()
                        .requestMatchers("/journal/**", "/user/**").authenticated()
                        .requestMatchers("/admin/**").hasRole("ADMIN")
                        .anyRequest().authenticated())
                .httpBasic(Customizer.withDefaults())
                .csrf(AbstractHttpConfigurer::disable)
                .build();
    }

    @Autowired
    public void configureGlobal(AuthenticationManagerBuilder auth) throws Exception {
        auth.userDetailsService(userDetailsService).passwordEncoder(passwordEncoder());
    }

    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }
}

## Circular Dependency in Spring Boot
Circular dependency happens when:
Class A depends on Class B
Class B depends on Class A

Spring cannot decide which bean to create first
Example
@Service
class A {
    @Autowired
    B b;
}

@Service
class B {
    @Autowired
    A a;
}


This causes startup failure in Spring Boot 2.6+

### Why it fails now
From Spring Boot 2.6 onward
Circular references are disabled by default to avoid hidden design problems

### How to allow circular dependency
application.yml
spring:
  main:
    allow-circular-references: true

application.properties
spring.main.allow-circular-references=true

This tells Spring to allow circular injection using proxies

### Should we enable it
Not recommended for production design
Better solution is to refactor

Use constructor injection properly
Use interface separation
Use @Lazy on one dependency