---
name: java-dev
description: Full-stack Java development — Java 17/21+, Spring Boot 3, Maven/Gradle, code review, project scaffolding, and enterprise best practices.
homepage: https://github.com/yangwl24/openclaw-java-dev
metadata: { "openclaw": { "requires": { "anyBins": ["java", "javac", "mvn", "gradle"] } } }
---

# Java Development (Integrated)

Complete OpenClaw skill for **Java backend development**, integrating community skills:
`java`, `coding-java`, `java-spring-boot`, `java-code-reviewer`, `senior-java`, and project scaffolding patterns.

## When to use

- User mentions Java, Spring Boot, Maven, Gradle, JPA, MyBatis, REST API, microservice
- Creating or extending a Java backend project (monolith or microservice)
- Code review, refactoring, bug fix, or performance tuning on `.java` files
- Scaffolding controllers, services, repositories, entities, DTOs
- Build/run/test failures (`mvn`, `gradle`, compilation, Spring context)

## Before coding — detect environment

Run checks in project root (use `{baseDir}/scripts/verify-env.ps1` on Windows or `verify-env.sh` elsewhere):

```bash
java -version
# Maven project?
test -f pom.xml && mvn -v
# Gradle project?
test -f build.gradle || test -f build.gradle.kts && gradle -v
```

| Signal | Action |
|--------|--------|
| `pom.xml` exists | Use **Maven** commands |
| `build.gradle(.kts)` exists | Use **Gradle** commands |
| `spring-boot` in dependencies | Follow Spring Boot 3 patterns below |
| JDK 21+ available | Prefer records, sealed classes, virtual threads where appropriate |
| JDK 17 only | Use Java 17 syntax; no preview features |

Default stack when user does not specify:
- **JDK 17**, **Spring Boot 3.2+**, **Maven**, **MySQL 8**, **MyBatis-Plus or JPA**

Ask before diverging from existing project conventions.

---

## Project structure (Spring Boot layered)

```
src/main/java/com/example/app/
├── Application.java              # @SpringBootApplication
├── controller/                   # REST layer — thin, no business logic
├── service/                      # business logic, @Transactional here
│   └── impl/
├── repository/ or mapper/        # JPA Repository or MyBatis Mapper
├── entity/ or domain/            # DB entities
├── dto/                          # request/response objects
├── config/                       # Security, Redis, Swagger, etc.
└── exception/                    # @ControllerAdvice handlers
src/main/resources/
├── application.yml
└── mapper/                       # MyBatis XML (if used)
src/test/java/                    # unit + integration tests
```

Rules:
- **Controller** → validate input, delegate to service, return DTO
- **Service** → transactions, business rules; never expose entities directly
- **Repository/Mapper** → data access only
- Enable `spring.jpa.open-in-view=false` for JPA projects

---

## Modern Java (17 / 21+)

### Prefer (Java 17+)

```java
// Records for immutable DTOs
public record UserDto(Long id, String name, String email) {}

// Text blocks for SQL/JSON
String sql = """
    SELECT id, name FROM users WHERE status = ?
    """;

// Pattern matching instanceof
if (obj instanceof String s) { process(s); }
```

### Java 21+ extras (when JDK allows)

```java
// Virtual threads for I/O-bound concurrency
Thread.startVirtualThread(() -> fetchData());
// or: Executors.newVirtualThreadPerTaskExecutor()

// Sealed hierarchy for domain models
public sealed interface Payment permits CardPayment, WalletPayment {}
```

### Avoid common pitfalls (from `java` skill)

| Pitfall | Fix |
|---------|-----|
| `==` on objects | Use `Objects.equals(a, b)` |
| Null returns | Prefer `Optional`, or validate early and throw |
| Mutable static state | Use instance fields or thread-safe structures |
| Raw collections | Always parameterize: `List<User>` |
| Catching `Exception` blindly | Catch specific types; log and rethrow or wrap |
| Shared mutable in threads | Use `ConcurrentHashMap`, atomic classes, or immutability |
| Resource leaks | try-with-resources for streams, connections, files |
| `equals` without `hashCode` | Override both together |

---

## Spring Boot 3 patterns

### REST controller

```java
@RestController
@RequestMapping("/api/users")
@RequiredArgsConstructor
public class UserController {
    private final UserService userService;

    @GetMapping("/{id}")
    public ResponseEntity<UserDto> get(@PathVariable Long id) {
        return userService.findById(id)
            .map(ResponseEntity::ok)
            .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<UserDto> create(@Valid @RequestBody CreateUserRequest req) {
        return ResponseEntity.status(HttpStatus.CREATED)
            .body(userService.create(req));
    }
}
```

### Global exception handler

```java
@RestControllerAdvice
public class GlobalExceptionHandler {
    @ExceptionHandler(MethodArgumentNotValidException.class)
    public ResponseEntity<Map<String, String>> handleValidation(MethodArgumentNotValidException ex) {
        var errors = ex.getBindingResult().getFieldErrors().stream()
            .collect(Collectors.toMap(FieldError::getField, FieldError::getDefaultMessage));
        return ResponseEntity.badRequest().body(errors);
    }

    @ExceptionHandler(Exception.class)
    public ResponseEntity<Map<String, Object>> handleGeneral(Exception ex) {
        return ResponseEntity.status(500)
            .body(Map.of("message", ex.getMessage()));
    }
}
```

### application.yml baseline

```yaml
spring:
  application:
    name: ${APP_NAME:my-service}
  profiles:
    active: ${SPRING_PROFILES_ACTIVE:local}
  datasource:
    url: jdbc:mysql://localhost:3306/mydb?useSSL=false&serverTimezone=Asia/Shanghai
    username: ${DB_USER:root}
    password: ${DB_PASS:}
  jpa:
    open-in-view: false
    hibernate:
      ddl-auto: validate

server:
  port: 8080

management:
  endpoints:
    web:
      exposure:
        include: health,info
```

Security checklist:
- Never commit secrets — use env vars or `${}` placeholders
- Validate all `@RequestBody` with `@Valid`
- Use Spring Security + JWT/OAuth2 for protected APIs
- Parameterize SQL — no string concatenation

Full patterns: `{baseDir}/reference/spring-boot-patterns.md`

---

## Build & run commands

### Maven

```bash
mvn clean compile                    # compile
mvn test                             # unit tests
mvn clean package -DskipTests        # build jar
mvn spring-boot:run                  # run dev server
mvn clean install --debug            # debug build failure
```

### Gradle

```bash
./gradlew build
./gradlew bootRun
./gradlew test --info
```

### Common fixes

| Error | Likely cause | Fix |
|-------|--------------|-----|
| `cannot find symbol` | Missing import or dependency | Add import; check `pom.xml` |
| `UnsupportedClassVersion` | JDK too old | Upgrade JDK or lower `java.version` |
| `Port 8080 in use` | Process running | Change port or kill process |
| `BeanCreationException` | Config/scan issue | Check `@ComponentScan`, YAML syntax |
| `Table doesn't exist` | Schema missing | Run migration/SQL init script |

---

## New project workflow

When user asks to **create** a Java project:

1. Confirm stack (see defaults above; offer numbered choices if unclear)
2. Scaffold standard directory layout
3. Generate: `pom.xml` or `build.gradle`, main class, sample controller/service
4. Add `application.yml`, `.gitignore`, `README.md` with startup steps
5. Optional: Docker Compose for MySQL, OpenAPI/Swagger, JWT

Tech stack selection template (ask user):

```
1. Java:      [1]17 [2]21
2. Spring:    [1]3.2 [2]3.3
3. Build:     [1]Maven [2]Gradle
4. Database:  [1]MySQL8 [2]PostgreSQL [3]H2
5. ORM:       [1]JPA [2]MyBatis [3]MyBatis-Plus
6. Extras:    [1]JWT [2]Redis [3]Swagger [4]Docker
```

Startup steps to include in README:

```bash
# 1. Import DB (if SQL provided)
mysql -u root -p < database/init.sql
# 2. Run backend
mvn spring-boot:run
# 3. Test API
curl http://localhost:8080/api/health
```

---

## Code review workflow (integrated from java-code-reviewer)

Trigger when user provides `git diff`, PR, or asks for review.

### Review dimensions

1. **Correctness** — logic bugs, null safety, edge cases
2. **Security** — injection, auth bypass, sensitive data exposure
3. **Performance** — N+1 queries, unnecessary object creation, blocking I/O
4. **Concurrency** — thread safety, deadlocks, virtual thread misuse
5. **Style** — naming, method length, SOLID, layering violations
6. **Consistency** — matches requirements/design docs if provided

### Severity levels

| Level | Meaning |
|-------|---------|
| **Critical** | Must fix before merge — bugs, security holes |
| **Major** | Should fix — design issues, missing validation |
| **Minor** | Nice to fix — style, minor inefficiency |
| **Suggestion** | Optional improvement |

### Report format

```markdown
# Java Code Review Report

## Summary
- Files reviewed: N
- Critical: X | Major: Y | Minor: Z | Suggestion: W

## Issues (Critical → Suggestion)

### [Critical] Issue title
- **File:** `path/Class.java:42`
- **Problem:** ...
- **Suggestion:**
  ```java
  // before
  ...
  // after
  ...
  ```
```

Full rules: `{baseDir}/reference/coding-standards.md` and `{baseDir}/reference/code-review-checklist.md`

---

## Coding standards (summary)

- **Naming:** classes `PascalCase`, methods/fields `camelCase`, constants `UPPER_SNAKE`
- **Methods:** single responsibility; prefer < 30 lines
- **Comments:** explain *why*, not *what*; Javadoc on public APIs
- **Logging:** use SLF4J (`log.info/warn/error`); never `System.out.println` in production code
- **Tests:** JUnit 5 + Mockito; test service layer with mocked repositories
- **Git:** one feature per commit; message format `feat:`, `fix:`, `refactor:`

Follow Google Java Style + Alibaba Java Development Manual (condensed in reference).

---

## MyBatis-Plus quick patterns

```java
@TableName("user")
public class User {
    @TableId(type = IdType.AUTO)
    private Long id;
    private String name;
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;
}

public interface UserMapper extends BaseMapper<User> {}

@Service
@RequiredArgsConstructor
public class UserServiceImpl extends ServiceImpl<UserMapper, User> implements UserService {}
```

---

## Safety

- Do not run destructive SQL (`DROP`, `TRUNCATE`) without explicit confirmation
- Do not commit `.env`, credentials, or production keys
- Prefer `./mvnw` / `./gradlew` wrapper when present
- Minimize scope — match existing project style; do not rewrite unrelated code

## References

- `{baseDir}/reference/coding-standards.md` — Google + Alibaba condensed rules
- `{baseDir}/reference/spring-boot-patterns.md` — Security, JPA, Actuator, Docker
- `{baseDir}/reference/code-review-checklist.md` — full review checklist

## Sources integrated

| Community skill | Contribution |
|-----------------|--------------|
| `java` (ivangdavila) | Null/concurrency/equality pitfalls |
| `coding-java` | Java 21+, virtual threads, Maven/Gradle |
| `java-spring-boot` | Production Spring Boot 3 config |
| `java-code-reviewer` | Structured review report |
| `senior-java` | Layered architecture, enterprise patterns |
| `fullstack-project-creator` | Project scaffolding workflow |
