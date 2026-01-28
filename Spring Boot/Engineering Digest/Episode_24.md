# Mockito Spring Boot | @Mock @InjectMocks

## What is Mockito
Mockito is a mocking framework used to create fake dependencies so you can test a class in isolation
Goal: Test business logic, not dependencies

### @Mock
Creates a mock object (fake implementation)

@Mock
UserRepository userRepository;

No real DB calls
Returns only what you define
Used in unit tests

### @InjectMocks
Creates the class under test and injects all mocks into it

@InjectMocks
UserService userService;

Mockito:
Uses constructor injection first
Then setter injection=
Then field injection

#### Basic Example 
Service class
@Service
public class UserService {

    private final UserRepository userRepository;

    public UserService(UserRepository userRepository) {
        this.userRepository = userRepository;
    }

    public String getUsername(Long id) {
        return userRepository.findById(id).orElse("NA");
    }
}

#### Unit Test (Mockito)
@ExtendWith(MockitoExtension.class)
class UserServiceTest {

    @Mock
    UserRepository userRepository;

    @InjectMocks
    UserService userService;

    @Test
    void shouldReturnUsername() {
        when(userRepository.findById(1L))
            .thenReturn(Optional.of("Rahul"));

        String result = userService.getUsername(1L);

        assertEquals("Rahul", result);
    }
}

No Spring context
Fast
True unit test

Verifying interactions
verify(userRepository).findById(1L);
verify(userRepository, times(1)).findById(1L);

### Common Mockito stubbing
when(repo.save(any(User.class))).thenReturn(user);
when(repo.count()).thenReturn(5L);
doThrow(new RuntimeException()).when(repo).deleteById(1L);
