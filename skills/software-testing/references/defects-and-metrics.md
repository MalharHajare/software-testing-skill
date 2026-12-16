# Defect Management, Metrics and Exit Criteria

## Defect management cycle
1. **Discovery**: a test fails or a review finds a problem. Confirm it is reproducible
   (not a flaky test or environment issue).
2. **Categorization**: assign severity and priority, plus module and root-cause source.
3. **Resolution**: developers fix (the skill proposes a fix unless asked to apply it).
4. **Verification**: re-run the failing test and related regression tests.
5. **Closure**: status becomes Closed if verified; otherwise reopen and send back.
6. **Reporting**: summarise all defects in the report (counts by severity and module, open vs closed).

Many names, one idea: bug, defect, fault, error, problem, incident, anomaly, variance,
failure, inconsistency.

### Severity (impact on the system)
| Level | Meaning |
|---|---|
| S1 Critical | Crash, data loss or corruption, security breach, core feature unusable, no workaround |
| S2 Major | Important feature broken or wrong results; workaround is hard |
| S3 Minor | Feature partly wrong; easy workaround |
| S4 Trivial | Cosmetic, typo, small UI issue |

### Priority (urgency to fix)
P1 fix now (blocks release or testing) · P2 fix before release · P3 fix when convenient.

### Defect record format
```
ID: DEF-001
Title: <short, specific>
Module/File: path/to/file.ext:line
Severity: S2   Priority: P1   Status: Open | Fixed | Verified | Closed | Reopened
Found by: <test ID or review>
Steps to reproduce: 1. … 2. … 3. …
Expected result: …
Actual result: …
Root-cause source: requirements | design | implementation | support tools | inadequate testing | evolution
Suggested fix: …
```

## Test case execution flow
Plan, scenarios and cases → execute → verify results → store logs → error report for
failures → track defects to closure.

## Metrics (compute what you can measure; write "not measured" otherwise)
| Metric | Formula | Tells us |
|---|---|---|
| Pass rate | passed / executed × 100 | Current health of the build |
| Test coverage | units (lines/branches/functions/requirements) tested / total | How much of the system the tests actually touch |
| Requirement coverage | requirements with ≥1 test / total requirements | Validation completeness |
| Defect density | defects / size (KLOC or per module) | Where quality is weakest (defect clusters) |
| Quality of testing (DRE) | defects found in testing / (found in testing + found after delivery) × 100 | How good testing is at catching bugs before users do |
| Test cost % | testing cost / total cost × 100 | Budget share (usually not measurable from code; skip) |
| Achieving budget | actual testing cost / budgeted cost | Budget control (skip unless given) |
| Effectiveness to business | loss due to problems / total resources processed | Business impact (skip unless given) |

For DRE, use issues labelled "bug" in the issue tracker or "fix" commits as a proxy for
post-delivery defects only if available, and say it's a proxy.

## Test criteria
- **Suspension criteria**: stop the test cycle when, for example, the build doesn't
  compile, the smoke test fails, the environment is down, or more than 30-40% of cases are
  blocked. Fix those first, then resume.
- **Exit criteria** (default, adjust per context):
  - 0 open S1/S2 defects
  - pass rate ≥ 95% (100% for smoke)
  - line coverage ≥ 80% and branch ≥ 70% on high-risk modules (≥ 60% overall)
  - every documented requirement has at least one test
  - the defect find rate is falling

## When to stop testing
Release deadline reached; pass % target met; requirement, function and code coverage
targets met; bug rate below threshold; alpha/beta period ended; budget used up.
The report states which of these apply and gives a verdict: **Ready**, **Ready with
risks** (list them), or **Not ready** (list blockers).
