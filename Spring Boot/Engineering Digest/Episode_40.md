# How to integrate Redis Cloud with Spring Boot Application

## What is Redis Cloud
Redis Cloud is a fully managed Redis service
No server setup
High availability
Automatic backups
Hosted on AWS / GCP / Azure
Used in production systems instead of local Redis

## Create Redis Cloud Instance
Steps (high level):
Go to redis.com
Sign up / login
Create a subscription
Create a database
Note down:
Host
Port
Password

These 3 are all you need

## Add Redis Dependency in Spring Boot
Maven
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-data-redis</artifactId>
</dependency>

<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-cache</artifactId>
</dependency>

Spring Boot uses Lettuce client by default (recommended)

## Configure Redis Cloud in application.yml
spring:
  redis:
    host: redis-12345.c123.ap-south-1-1.ec2.cloud.redislabs.com
    port: 12345
    password: your_redis_password
    ssl: true

ssl: true is important for Redis Cloud

## Enable Caching in Spring Boot
@EnableCaching
@SpringBootApplication
public class Application {

    public static void main(String[] args) {
        SpringApplication.run(Application.class, args);
    }
}

## Test Redis Connection Using RedisTemplate
@Component
public class RedisTestRunner {

    @Autowired
    private StringRedisTemplate stringRedisTemplate;

    @PostConstruct
    public void testRedis() {
        stringRedisTemplate.opsForValue().set("env", "redis-cloud");
        System.out.println(stringRedisTemplate.opsForValue().get("env"));
    }
}

If console prints
redis-cloud
Redis Cloud is connected successfully

## Using Redis as Cache (@Cacheable)
@Service
public class UserService {

    @Cacheable(value = "users", key = "#id")
    public User getUserById(Long id) {
        simulateSlowCall();
        return findUserFromDB(id);
    }

    private void simulateSlowCall() {
        try {
            Thread.sleep(3000);
        } catch (InterruptedException ignored) {}
    }
}


First call → slow
Next calls → instant (from Redis)

## Configure Cache TTL (Important)
@Configuration
public class RedisConfig {
    @Bean
    public RedisCacheConfiguration cacheConfiguration() {
        return RedisCacheConfiguration.defaultCacheConfig()
                .entryTtl(Duration.ofMinutes(10))
                .disableCachingNullValues();
    }
}

## Serialization (Avoid Common Issues)
By default Redis stores binary data
Best practice → JSON

@Bean
public RedisTemplate<String, Object> redisTemplate(
        RedisConnectionFactory connectionFactory) {

    RedisTemplate<String, Object> template = new RedisTemplate<>();
    template.setConnectionFactory(connectionFactory);
    template.setKeySerializer(new StringRedisSerializer());
    template.setValueSerializer(new GenericJackson2JsonRedisSerializer());
    return template;
}

