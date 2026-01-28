# JUnit Testing in Spring Boot | @Test @ParameterizedTest @CsvSource @ArgumentsSource @SpringBootTest

## Unit Testing 
Unit testing is the practice of testing individual units of code (like a method or class) in isolation to ensure they work as expected

Focuses on logic correctness
Uses mocked dependencies
Fast, automated, and run frequently during development
In Spring Boot, unit tests typically test service or utility classes, not the full application context

## Maven Dependency for Unit Testing (Spring Boot + JUnit 5)
If you’re using Spring Boot, this single dependency is enough 

<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-test</artifactId>
    <scope>test</scope>
</dependency>

@SpringBootTest is used to load the full Spring Boot application context for testing

### What this dependency includes (important ones)
JUnit 5 (Jupiter) → @Test, @ParameterizedTest
Mockito → mocking dependencies
AssertJ → fluent assertions
Spring Test → Spring testing support

#### Example Unit Test (Pure Unit Test)
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

class CalculatorTest {

    @Test
    void add_shouldReturnSum() {
        int result = 2 + 3;
        assertEquals(5, result);
    }
}

No Spring context
Fast
True unit test

## JUnit Testing in Spring Boot

### @Test
Used to mark a method as a test case

@Test
void shouldAddTwoNumbers() {
    int sum = calculator.add(2, 3);
    assertEquals(5, sum);
}

Basic unit testing
No parameters
Repetition for multiple inputs

### @BeforeEach
Runs before every test method

@BeforeEach
void setup() { }

### @AfterEach
Runs after every test method

@AfterEach
void cleanup() { }

### @BeforeAll
Runs once before all tests

@BeforeAll
static void init() { }

### @AfterAll
Runs once after all tests

@AfterAll
static void destroy() { }

### @ParameterizedTest
Runs the same test logic multiple times with different inputs

@ParameterizedTest
@ValueSource(ints = {1, 2, 3})
void shouldBePositive(int number) {
    assertTrue(number > 0);
}

Reduces duplicate test code
Improves coverage

### @CsvSource
Used with @ParameterizedTest to pass multiple parameters

@ParameterizedTest
@CsvSource({
    "2,3,5",
    "1,1,2",
    "5,5,10"
})
void shouldAddNumbers(int a, int b, int expected) {
    assertEquals(expected, calculator.add(a, b));
}

Best for input–output based testing
Very readable
Limited to simple values

### @ArgumentsSource
Used when test data is complex or reusable

Custom Arguments Provider
class AdditionArguments implements ArgumentsProvider {
    @Override
    public Stream<? extends Arguments> provideArguments(ExtensionContext context) {
        return Stream.of(
            Arguments.of(2, 3, 5),
            Arguments.of(4, 6, 10)
        );
    }
}

Usage:
@ParameterizedTest
@ArgumentsSource(AdditionArguments.class)
void shouldAddNumbers(int a, int b, int expected) {
    assertEquals(expected, calculator.add(a, b));
}

Clean separation of data & logic
Reusable across test classes
Ideal for complex objects

### @SpringBootTest
Loads the entire Spring Application Context

@SpringBootTest
class UserServiceTest {

    @Autowired
    UserService userService;

    @Test
    void shouldCreateUser() {
        assertNotNull(userService);
    }
}

Integration testing
Beans, configs, DB, security all loaded
Slow compared to unit tests

## Code Coverage
Code coverage measures how much of your source code is executed when your tests run
It helps answer: “Did my tests actually test the code?”

### What code coverage measures
Line coverage
% of lines executed

Branch coverage
% of if / else / switch paths executed

Method coverage
% of methods called

Class coverage
% of classes touched

### Why code coverage matters
Finds untested code paths
Improves confidence before release
Required in many CI pipelines (Sonar, Jenkins)
High coverage ≠ good tests (logic quality still matters)

### Code coverage in Spring Boot (JaCoCo – standard)
Maven dependency / plugin
<plugin>
    <groupId>org.jacoco</groupId>
    <artifactId>jacoco-maven-plugin</artifactId>
    <version>0.8.11</version>
    <executions>
        <execution>
            <goals>
                <goal>prepare-agent</goal>
            </goals>
        </execution>
        <execution>
            <id>report</id>
            <phase>test</phase>
            <goals>
                <goal>report</goal>
            </goals>
        </execution>
    </executions>
</plugin>

Run tests
mvn test

View report
target/site/jacoco/index.html

