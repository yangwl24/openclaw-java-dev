# Java Coding Standards (Condensed)

Merged from Google Java Style Guide, Alibaba Java Development Manual, and Clean Code principles.

## Naming

| Element | Rule | Example |
|---------|------|---------|
| Class / Interface | PascalCase, noun | `UserService`, `OrderRepository` |
| Method | camelCase, verb | `findById`, `createOrder` |
| Variable | camelCase | `userName`, `orderList` |
| Constant | UPPER_SNAKE | `MAX_RETRY_COUNT` |
| Package | lowercase | `com.example.shop.order` |
| Boolean | `is/has/can` prefix | `isActive`, `hasPermission` |

## Class design

- One public class per file; filename matches class name
- Prefer composition over inheritance
- Favor immutability: `record`, `final` fields, unmodifiable collections
- Do not use raw types: `List<String>` not `List`
- Limit method parameters to ≤ 5; use DTO/record for more

## Null & equality

```java
// Good
Objects.requireNonNull(name, "name must not be null");
Optional<User> user = repository.findById(id);
Objects.equals(a, b);

// Bad
if (name == null) return null;  // silent null propagation
if (str == otherStr)              // reference equality on strings
```

## Exception handling

- Catch specific exceptions, not bare `Exception`
- Never swallow exceptions (empty catch block)
- Use custom business exceptions for domain errors
- Log with context: `log.error("Failed to create order, userId={}", userId, e)`

```java
// Good
try {
    process(file);
} catch (IOException e) {
    throw new BusinessException("File processing failed", e);
}
```

## Collections & streams

- Return empty collections, not `null`: `Collections.emptyList()`
- Use `stream()` for transform/filter; avoid side effects in streams
- Do not modify collection while iterating — use iterator or stream

## Concurrency

- Prefer `java.util.concurrent` over manual `wait/notify`
- Document thread-safety of shared classes
- Use virtual threads (Java 21+) for I/O-bound tasks, not CPU-bound
- Avoid `synchronized` on public methods when possible — use finer locks

## SQL & database (Alibaba)

- Always use parameterized queries / ORM — no string-concat SQL
- `SELECT *` discouraged in production — specify columns
- Transactions in service layer, not controller
- Add indexes for WHERE/JOIN columns; watch N+1 with JPA (`@EntityGraph`, fetch join)

## Logging

```java
// Good — parameterized
log.info("User {} logged in from {}", userId, ip);

// Bad — string concat (always evaluated)
log.debug("User " + userId + " data: " + heavyObject);
```

- ERROR: needs intervention
- WARN: recoverable anomaly
- INFO: key business events
- DEBUG: dev troubleshooting only

## Spring-specific

- `@Transactional` on service impl, not interface (proxy caveat)
- Constructor injection via `@RequiredArgsConstructor` — avoid field `@Autowired`
- DTO for API boundary; never expose JPA entity with lazy relations
- Validate input: `@Valid`, `@NotNull`, `@Size`, etc.

## Security (Alibaba + OWASP)

- Validate all external input
- Escape output in templates
- No hardcoded passwords/keys
- Principle of least privilege for DB users
- Rate-limit auth endpoints

## Test

- Unit test: service with mocked dependencies
- Integration test: `@SpringBootTest` + Testcontainers or H2
- Name tests: `methodName_scenario_expectedResult`
- AAA pattern: Arrange → Act → Assert
