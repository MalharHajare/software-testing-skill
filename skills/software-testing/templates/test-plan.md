# Test Plan: <Project name>

> Based on the IEEE 829 steps. Keep it to about one screen.

| Field | Value |
|---|---|
| Project / version | <name> @ <commit or version> |
| Prepared by / date | software-testing skill / <YYYY-MM-DD> |
| Reference documents | README, <requirements, issues, design docs> |

## 1. Product analysis
- **What it is:** <one line: app type, stack>
- **Who uses it:** <users>
- **Context and key quality attributes:** <3-5, e.g. correctness of calculations, security of auth, UI responsiveness>

## 2. Test strategy
- **Levels:** unit · integration · system · smoke · regression · acceptance <keep the ones that apply>
- **Techniques:** <white-box: branch coverage, basis path on X; black-box: EP + BVA on Y; decision table on Z>
- **Non-functional:** <performance: …; security: …; or "out of scope because …">
- **Tools:** <test runner, coverage tool, audit tool>

## 3. Test objectives
| Feature / module | Risk (H/M/L) | Objective |
|---|---|---|
| <module> | H | <what we want to prove or find> |

## 4. Test criteria
- **Suspension:** <e.g. build fails, smoke fails, env missing>
- **Exit:** 0 open S1/S2 · pass rate ≥ 95% · branch coverage ≥ 70% on high-risk modules · every requirement has a test

## 5. Resources and environment
- <OS, runtime versions, DB/services, test data, env vars needed; local only>

## 6. Schedule and estimation
- <for an automated pass: "single session"; otherwise phases with rough effort>

## 7. Deliverables
- Before: this plan, test cases
- During: test scripts, test data, traceability matrix, execution logs
- After: TEST_REPORT.md, defect list, how-to-run notes
