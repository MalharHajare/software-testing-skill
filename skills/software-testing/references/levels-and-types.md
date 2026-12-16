# Levels and Types of Testing

## V-model: each build phase has a matching test phase
```
Requirements analysis ─────────────────── Acceptance testing (UAT)
   System / high-level design ─────────── System testing
      Architectural design ────────────── Integration testing
         Module / low-level design ────── Unit testing
                     └── Coding (code review, test case review) ──┘
```
- Testing starts at requirements: UAT cases are written while gathering requirements,
  integration cases during architecture, and unit cases during module design.
- Verification on the left (reviews); validation on the right (execution).
- Fits: clear and stable requirements, defined acceptance criteria, small to medium
  projects, stable tech.
- Weakness: rigid, no working software until late, no built-in risk analysis. For
  agile projects, apply the *mapping* (each artifact gets a matching test) continuously rather than as phases.

## Levels
### Unit testing (white-box, by developers)
Smallest testable part (function, class, module). Check:
- the module **interface** (data flows in and out correctly),
- **local data structures** keep their integrity,
- **boundary conditions**,
- independent paths and **error-handling paths**.
Use **drivers** (callers) and **stubs** (fake dependencies), which today means test
harnesses, mocks, fakes and fixtures.

### Integration testing
Checks that unit-tested modules work together; integrate incrementally so defects are easy to isolate.
- **Top-down**: start from main/controller, add subordinate modules level by level
  (depth-first or breadth-first), with stubs for missing lower modules. Do regression after each addition.
- **Bottom-up**: start from atomic modules, group them into clusters, test with drivers,
  move up a level and remove drivers.
- Today this covers API ↔ DB, service ↔ service, and frontend ↔ backend contract tests.

### System testing
The complete integrated system against its requirements: external interfaces, complex
features, security, performance, installability, user experience, documentation.

### Acceptance testing (UAT)
Validates business requirements in the user's environment, done by end users or business reps.
- **Alpha**: internal testers at the developer's site; white- and black-box; lab
  environment; longer cycle; checks quality before beta.
- **Beta**: real users in the real environment; black-box; checks reliability,
  security and robustness; collects user feedback; a few weeks.

## Special-purpose types
| Type | Purpose | How the skill does it |
|---|---|---|
| **Smoke** | Prove the build isn't broken ("does it smoke?"), end to end, fast; run on every build | Tag a tiny suite (build, start, 1-3 critical paths) and make it CI's first job |
| **Regression** | New changes didn't break existing features | Full suite after change; sample of all functions + tests for affected and changed areas; a test for every bug fixed |
| **Recovery** | After a crash, is data recovered and state restored? | Kill or interrupt mid-operation in tests; check transactions roll back and files aren't corrupt |
| **Compatibility** | Works across OS, browser, device and runtime versions | CI matrix |

## Performance testing
Checks that the system behaves well under expected workload: responsiveness, stability,
scalability. Finds bottlenecks (DB, memory, network).
| Type | Purpose |
|---|---|
| Load | Behaviour under expected user/load levels |
| Stress | Push past peak to find the breaking point |
| Spike | Sudden large jumps in load |
| Endurance / soak | Sustained load over time: leaks, degradation |
| Volume | Huge data amounts |
| Scalability | How performance changes as load or resources grow |

Attributes: **speed** (response time), **scalability** (load handled), **stability**
(under varying load), **reliability** (keeps working correctly over time).
Limitations: production can still differ; needs skill to script and interpret.
**Safety:** only against localhost/dev/staging the user owns. Prefer micro-benchmarks
(pytest-benchmark, `go test -bench`, Vitest bench) or a short `k6`/`autocannon`/`locust` run
if the tool is already installed. Report p50/p95 latency, throughput and errors.

## Security testing
Finds vulnerabilities so data and resources are protected from unauthorized access.
Principles to check:
- **Confidentiality**: only authorized users see sensitive data (no secrets in repo or
  logs, no data leakage in errors).
- **Integrity**: data is changed only by authorized actions (input validation, no
  injection, safe deserialization).
- **Authentication & authorization**: identity verified; permissions enforced on every
  route or action (test as anonymous, as user A on user B's data, as non-admin).
- **Availability**: stays up (rate limiting, timeouts, bounded input sizes).
- **Non-repudiation / accountability**: important actions are logged and traceable.
Practical checks: dependency audit, secret scan (`git grep` for keys/tokens patterns),
OWASP Top 10 review of input handling, auth tests. Non-destructive, local only.
