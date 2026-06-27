# Java Code Review Checklist

Use when reviewing git diff, PR, or source files. Output report per SKILL.md format.

## 1. Correctness

- [ ] Logic handles null inputs and empty collections
- [ ] Boundary conditions (0, negative, max int, empty string)
- [ ] Correct equals/hashCode for entities used in sets/maps
- [ ] Resource cleanup (try-with-resources)
- [ ] Correct exception types thrown and caught

## 2. Security

- [ ] No SQL/command injection (parameterized queries only)
- [ ] Input validation on all API endpoints
- [ ] Auth/authz on protected routes
- [ ] No secrets in code or config committed to repo
- [ ] Sensitive fields not logged (password, token, ID card)
- [ ] CORS configured intentionally, not `*` in production

## 3. Performance

- [ ] No N+1 query (JPA lazy loading in loops)
- [ ] Pagination for list endpoints (no unbounded `findAll()`)
- [ ] Appropriate indexes for query patterns
- [ ] No blocking calls on reactive/event threads
- [ ] Connection pool sized appropriately

## 4. Concurrency

- [ ] Shared mutable state is thread-safe or avoided
- [ ] `@Transactional` scope is correct (read-only where applicable)
- [ ] No deadlock-prone lock ordering
- [ ] Virtual threads not used for CPU-heavy work

## 5. Architecture & style

- [ ] Controller is thin — logic in service
- [ ] DTO at API boundary, not entity
- [ ] Single responsibility per class/method
- [ ] Consistent naming with project conventions
- [ ] No magic numbers — use constants or config
- [ ] Dependencies injected via constructor

## 6. Tests & docs

- [ ] New logic has unit tests
- [ ] Public API has Javadoc or OpenAPI annotation
- [ ] README updated if setup/API changed
- [ ] Breaking changes documented

## Report template

Copy and fill:

```markdown
# Java Code Review Report

**Date:** YYYY-MM-DD
**Reviewer:** OpenClaw (java-dev skill)
**Scope:** [files / PR / diff summary]

## Summary

| Severity | Count |
|----------|-------|
| Critical | 0 |
| Major | 0 |
| Minor | 0 |
| Suggestion | 0 |

## Findings

### [Critical] Title

- **Location:** `com/example/Foo.java:42`
- **Issue:** Description
- **Recommendation:**

```java
// suggested fix
```

## Positive notes

- What was done well

## Consistency check (if requirements provided)

- [ ] Matches stated requirements
- [ ] Matches design/API contract
```

## Auto-escalate to Critical

- Hardcoded credentials
- SQL string concatenation with user input
- Missing auth on admin endpoints
- Data loss risk (wrong cascade, missing transaction)
