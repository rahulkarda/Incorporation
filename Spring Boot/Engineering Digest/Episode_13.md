# ResponseEntity in Spring Boot | Handling HttpStatus while creating REST API

## HTTP Status Codes 
An HTTP status code is a three-digit numeric code returned by a web server as part of the response to an HTTP request made by a client
HTTP status codes tell the client what happened to their request

### Why HTTP status codes are 3 digits
The three digits are used to classify responses clearly and systematically

Each digit has meaning:
| Digit     | Meaning                        |
| --------- | ------------------------------ |
| 1st digit | Response category (1xx–5xx)    |
| 2nd digit | Specific group inside category |
| 3rd digit | Exact condition                |

Example
404
4 → Client error
0 → General category
4 → Resource not found

### 1xx Informational
Request received, still processing

Example
100 Continue → client can continue sending data

### 2xx Success
Request processed successfully

200 OK → request successful
201 Created → resource created
202 Accepted → request accepted, processing later
204 No Content → success but no response body

### 3xx Redirection
Client must take another action

301 Moved Permanently → URL changed permanently
302 Found → temporary redirect
304 Not Modified → use cached version

### 4xx Client Errors
Client sent wrong request

400 Bad Request → invalid input
401 Unauthorized → login required
403 Forbidden → no permission
404 Not Found → resource not found
409 Conflict → duplicate or conflict data

### 5xx Server Errors
Server failed to process valid request

500 Internal Server Error → server crash
502 Bad Gateway → invalid upstream response
503 Service Unavailable → server down
504 Gateway Timeout → server took too long

### Easy Memory Trick
2xx → Success
3xx → Redirect
4xx → Client fault
5xx → Server fault

## ResponseEntity in Spring Boot
The ResponseEntity class is part of the Spring Framework and is commonly used in Spring Boot applications to customize the HTTP response
It provides methods for setting the response status, headers, and body. You can use it to return different types of data in your controller methods, such as JSON, XML, or even HTML

ResponseEntity<T> represents the entire HTTP response
It contains:
Body
Status code
Headers

It gives full control over API responses

### Why use ResponseEntity
Without ResponseEntity
return user;
Spring sends status 200 OK always

With ResponseEntity
return ResponseEntity.status(HttpStatus.CREATED).body(user);
You control the HTTP status

### Basic Syntax
ResponseEntity<T>

Example:
ResponseEntity<User>

### Common Usage
200 OK
return ResponseEntity.ok(user);

201 Created
return new ResponseEntity<>(user, HttpStatus.CREATED);

204 No Content
return ResponseEntity.noContent().build();

400 Bad Request
return ResponseEntity.badRequest().body("Invalid data");

404 Not Found
return ResponseEntity.status(HttpStatus.NOT_FOUND).build();

500 Internal Server Error
return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();

### Typical REST Example
@GetMapping("/{id}")
public ResponseEntity<User> getUser(@PathVariable String id) {
    return repo.findById(id)
        .map(ResponseEntity::ok)
        .orElse(ResponseEntity.notFound().build());
}

