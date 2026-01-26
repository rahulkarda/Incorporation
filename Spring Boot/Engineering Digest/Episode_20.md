# Adding Authentication to Journal Endpoints

## SecurityContextHolder
It is a core component of Spring Security
It acts as a static utility class that:
Holds the SecurityContext for the current thread, making the authenticated user's details available throughout the request's execution
Provides access to the Authentication object, which contains the principal's identity (username), credentials, and granted authorities (roles)
Simplifies retrieval of user information, such as the username, using SecurityContextHolder.getContext().getAuthentication().getName()
By using SecurityContextHolder, developers can easily implement authorization checks and ensure that specific actions are performed only by the authenticated user