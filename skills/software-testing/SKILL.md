---
name: software-testing
description: Plan, design, run and report software tests for any codebase using classic software-testing principles (the 7 testing principles, V-model, verification & validation, white-box and black-box techniques, defect management, test metrics). Use when the user asks to "test my project", "write tests", "make a test plan", "check test coverage", "find bugs", "do a QA pass", "generate test cases", "run a testing report", or wants unit, integration, system, acceptance, regression, smoke, performance or security testing. Produces a test report where every section explains in 1-2 lines what the test tells us, and ends with prioritized tips to improve.
---

# Software Testing

A complete, principle-driven testing workflow. It follows the classic syllabus of
software testing (testing principles, V-model, V&V, defect management, test levels,
white/black-box techniques, test plans, test cases, metrics) and applies it to a
real codebase, ending in a readable report.

> Mindset: testing is **constructively destructive**. Adopt a "test to break"
> attitude: the goal is to find defects, not to prove the code works.

## Reference files (read when needed)

| File | Read it when |
|---|---|
| `references/principles.md` | Always, at the start: the 7 principles drive every decision below |
| `references/techniques.md` | Designing test cases (coverage, basis path, loops, EP, BVA, decision tables, graph-based) |
| `references/levels-and-types.md` | Choosing levels (unit to acceptance) and types (smoke, regression, performance, security) |
| `references/defects-and-metrics.md` | Logging defects, severity/priority, computing metrics, exit criteria |
| `templates/test-plan.md` | Writing the test plan (Step 3) |
| `templates/test-case.md` | Writing test cases in a table |
| `templates/report.md` | Writing the final report (Step 8): **always use this template** |
| `scripts/hotspots.sh` | Finding defect-cluster candidates from git history |

## Workflow

Do the steps in order. Keep the user posted briefly as each step finishes.

### Step 1: Analyze the product (context dependent)
"You cannot test a product without information about it."
- Read the README, the manifest files (package.json, pyproject.toml, go.mod, Cargo.toml,
  pom.xml, *.xcodeproj, etc.), the entry points and any docs or requirements.
- Identify: the language and framework, the app type (web, API, CLI, mobile, library,
  data pipeline, game), the existing test framework and how tests are run, the CI config,
  and existing coverage tooling.
- Decide the **context** (principle 7): an e-commerce site stresses payments, UI and load;
  a CLI stresses argument parsing and exit codes; a library stresses its public API contract.
  Write down the 3-5 quality attributes that matter most for *this* project.

### Step 2: Assess risk (exhaustive testing is impossible)
- Run `bash <skill-dir>/scripts/hotspots.sh <repo>` to list the files that change most
  often and are largest (**defect clustering**: about 80% of bugs live in about 20% of modules).
- Estimate cyclomatic complexity of the key functions (count decisions + 1, or use a tool
  such as `lizard`, `radon cc`, `eslint complexity`, `gocyclo` if already available).
- Rank modules by risk = business impact × likelihood (churn, complexity, missing tests,
  external I/O, money, auth, data loss). Test the top of the list deepest.

### Step 3: Write a lightweight test plan
Fill `templates/test-plan.md` (IEEE 829 steps: scope, strategy, objectives,
suspension and exit criteria, environment, deliverables). Keep it short: one screen.
Save it as `TEST_PLAN.md` (or in `docs/testing/` if the project has a docs folder).
If the user only wants a quick pass, fold the plan into the report instead.

### Step 4: Verification (static: "are we building the product right?")
Before running anything, review:
- Code review of high-risk modules: unhandled errors, unchecked input, off-by-one,
  null/None handling, resource leaks, race conditions, hard-coded secrets.
- Requirements vs implementation: does each documented feature exist? (validation seed)
- Run the project's existing linters/type checkers if configured.
Record findings as defects (Step 7).

### Step 5: Design test cases (dynamic)
Use `references/techniques.md`. For each high-risk unit pick techniques deliberately:
- **White-box** (you have the code): statement → branch → condition → multiple-condition
  coverage; **basis path testing** (V(G) independent paths = minimum test count);
  **loop testing** (0, 1, 2, m, n-1, n, n+1 passes).
- **Black-box** (behaviour from spec): **equivalence partitioning**, **boundary value
  analysis**, **cause-effect graph / decision table**, requirement-based tests.
- **Graph-based**: control-flow and data-flow (def-use) paths for tricky logic or state machines.
Write each case with ID, description, preconditions, steps, test data, expected result
(see `templates/test-case.md`). Good cases are accurate, essential, economical,
traceable, repeatable, reusable, and have a real chance of catching an error.

### Step 6: Implement and execute by level (V-model right side)
Use the project's **existing** test framework and conventions. Only add a framework if
none exists, and pick the ecosystem standard (pytest, Vitest/Jest, JUnit, Go testing,
XCTest/Swift Testing, cargo test). See `references/levels-and-types.md`.
1. **Unit**: interfaces, local data structures, boundaries, error paths; use stubs/drivers (mocks/fakes).
2. **Integration**: modules together (top-down with stubs or bottom-up with drivers); real DB/HTTP via test containers or fakes where practical.
3. **System**: end-to-end flows, external interfaces, install/build, docs accuracy.
4. **Smoke**: a fast suite that proves the build is not broken (good for CI on every push).
5. **Regression**: re-run the whole suite after changes; add a test for every bug found.
6. **Non-functional** (only where context demands it):
   - Performance: a small load/timing check against a **local or dev** instance only.
   - Security: input validation, authn/authz checks, secrets in repo, dependency audit
     (`npm audit`, `pip-audit`, `cargo audit`, etc.), mapped to CIA + non-repudiation.
7. **Acceptance (UAT)**: write user-scenario test cases from the README/requirements
   (validation: "are we building the right product?"). Mark them for a human to run if
   they cannot be automated.

Run the tests, collect pass/fail counts and coverage (`--coverage`, `pytest --cov`,
`go test -cover`, etc.). Never weaken or delete an existing test to make it pass.

### Step 7: Defect management
For every failure or review finding follow the cycle: **discover → categorize → (fix) →
verify → close → report**. Log each with ID, title, steps to reproduce, expected vs actual,
severity, priority, module and status (see `references/defects-and-metrics.md`).
- Do **not** fix production code unless the user asked; propose the fix instead.
- If the user asked for fixes: fix, re-run (verification), then mark closed.

### Step 8: Report
Write the report with `templates/report.md` and save it as `TEST_REPORT.md` in the
repo root (or `docs/testing/`), then summarise it in chat. Rules:
- **Every section and every test type includes a "What this tells us" line**: 1-2 plain
  sentences on what that result means for the project (for example: "Branch coverage of
  48% in `payments/` means half the decision paths in your money-handling code have never
  run in a test, so a bug there would reach users unnoticed.").
- Include the metrics from `references/defects-and-metrics.md` that you could actually measure;
  write "not measured" rather than inventing numbers.
- Apply the exit criteria: say clearly whether the project is **ready / ready with risks / not ready**.
- **End with "How to improve"**: prioritized, concrete tips (P1/P2/P3), each with the file
  or module, the action, and the principle behind it. Always include at least one tip
  against the **pesticide paradox** (refresh tests) and one about **early testing** (CI, TDD, pre-commit).

## Rules
- Be honest: report what was really run. If something could not run (missing env, secrets,
  services), say so and explain how to run it.
- Absence of failures is not proof of correctness (principle 4); say what is *not* covered.
- Safe by default: no load tests or security probes against production or third-party
  hosts; no destructive commands on real data; no secrets written into tests.
- Match the project's style, folder layout and naming for new tests.
- Keep explanations simple: the report should make sense to a student or a non-tester.
