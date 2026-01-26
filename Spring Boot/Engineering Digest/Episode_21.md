# Role Based Authorization in Spring Boot Project

## hasRole in Spring Security
hasRole is used to restrict access to an API or path to users having a single specific role
If the user does not have that role, access is denied

### Example Use Case
Only users with ADMIN role should access admin APIs

Spring Security Configuration Example
@Bean
SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {
    http
        .authorizeHttpRequests(auth -> auth
            .requestMatchers("/admin/**").hasRole("ADMIN")
            .requestMatchers("/user/**").hasRole("USER")
            .anyRequest().authenticated()
        )
        .httpBasic();

    return http.build();
}

### How hasRole Works Internally
hasRole("ADMIN")
Spring actually checks for role
ROLE_ADMIN

Spring automatically adds the ROLE_ prefix

### hasRole vs hasAnyRole
hasRole
Allows access only if the user has one specific role
.hasRole("ADMIN")

hasAnyRole
Allows access if the user has any one of the specified roles
.hasAnyRole("ADMIN", "MANAGER")

### Access Behavior Example
Path
/admin

Allowed
User with ADMIN role

Denied
User with USER or GUEST role

### When to Use hasRole
When an endpoint must be restricted to exactly one role
Admin only APIs
Critical system operations