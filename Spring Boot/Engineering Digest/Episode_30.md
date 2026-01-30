# Spring Boot Tutorial: How to Consume External POST APIs Effectively

## Using WebClient 

Add dependency
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-webflux</artifactId>
</dependency>

### Configure WebClient Bean
@Configuration
public class WebClientConfig {

    @Bean
    public WebClient webClient(WebClient.Builder builder) {
        return builder
                .baseUrl("https://api.external.com")
                .build();
    }
}

### DTOs (Request & Response)
@Data
public class PaymentRequest {
    private String orderId;
    private double amount;
}

@Data
public class PaymentResponse {
    private String status;
    private String transactionId;
}

### Consume External POST API
@Service
public class PaymentService {

    private final WebClient webClient;

    public PaymentService(WebClient webClient) {
        this.webClient = webClient;
    }

    public PaymentResponse makePayment(PaymentRequest request) {
        return webClient.post()
                .uri("/payments")
                .contentType(MediaType.APPLICATION_JSON)
                .bodyValue(request)
                .retrieve()
                .bodyToMono(PaymentResponse.class)
                .block(); // blocking for simplicity
    }
}

### Adding Headers (Auth, Tokens)
webClient.post()
    .uri("/payments")
    .header(HttpHeaders.AUTHORIZATION, "Bearer " + token)
    .bodyValue(request)
    .retrieve()
    .bodyToMono(PaymentResponse.class)
    .block();