# Test Report: <Project name>

<!--
HOW TO FILL THIS TEMPLATE (delete this comment in the real report)
- Every section has a "💡 What this tells us" line: 1-2 plain sentences that explain what the
  result MEANS for this project (impact, risk, confidence), not a restatement of the numbers.
- Only report what was really run or measured. Write "Not run: <reason>" or "Not measured" otherwise.
- Remove sections that are out of scope for this project's context, but say why in section 2.
- Keep it readable for a student or a non-tester: short sentences, no unexplained jargon.
-->

| | |
|---|---|
| **Project / version** | <name> @ <commit / version> |
| **Date** | <YYYY-MM-DD> |
| **Tested by** | software-testing skill |
| **Stack** | <language, framework, test runner> |
| **Verdict** | 🟢 Ready · 🟡 Ready with risks · 🔴 Not ready (pick one) |

## 1. Executive summary
<3-4 sentences: what was tested, the headline numbers, the biggest risk, the verdict.>

| Tests run | Passed | Failed | Skipped | Pass rate | Line cov. | Branch cov. | Open defects (S1/S2/S3/S4) |
|---|---|---|---|---|---|---|---|
| <n> | <n> | <n> | <n> | <x%> | <x%> | <x%> | <a/b/c/d> |

💡 **What this tells us:** <e.g. "Most features work, but the two failing checkout tests mean
a customer could be charged twice. That alone blocks a release.">

## 2. Context and scope (principle: testing is context dependent)
- **What the product is:** <one line>
- **Quality attributes that matter most:** <list>
- **In scope:** <modules, levels, types>
- **Out of scope / not run:** <item, with reason>

💡 **What this tells us:** <why this mix of tests fits this kind of project, and what stays unknown because of what was left out.>

## 3. Risk analysis and defect clusters (principles: exhaustive testing is impossible; defect clustering)
| Rank | Module / file | Churn | Bug-fix commits | Complexity (max V(G)) | Risk |
|---|---|---|---|---|---|
| 1 | <path> | <n> | <n> | <n> | H |

💡 **What this tells us:** <e.g. "About 70% of past fixes touched `cart/` and `auth/`. These are
the fragile parts, so they got the deepest tests.">

## 4. Verification: static review ("are we building the product right?")
| Finding | File:line | Severity | Defect ID |
|---|---|---|---|
| <unhandled None on empty input> | <path:42> | S2 | DEF-00x |

Linters / type checkers: <tool: result, or "not configured">

💡 **What this tells us:** <whether the code is built carefully: error handling, input checks, code hygiene.>

## 5. Results by test level

### 5.1 Unit testing (white-box)
| Module | Tests | Pass | Fail | Line cov. | Branch cov. | Techniques used |
|---|---|---|---|---|---|---|
| <module> | <n> | <n> | <n> | <x%> | <x%> | branch, basis path (V(G)=n), loop, BVA |

Basis path example: `<function>` has V(G) = <n>, so <n> independent paths, <k> covered by tests.

💡 **What this tells us:** <whether the individual building blocks are reliable, and which logic paths have never been run.>

### 5.2 Integration testing
| Interface tested | Approach (top-down/bottom-up) | Result |
|---|---|---|
| <API ↔ DB> | <bottom-up with driver> | <pass/fail> |

💡 **What this tells us:** <whether the parts actually work together: data passed correctly between modules, contracts kept.>

### 5.3 System testing (end-to-end)
| Scenario | Result | Notes |
|---|---|---|
| <user signs up → orders → pays> | <pass/fail> | |

💡 **What this tells us:** <whether the complete product does its main jobs from start to finish.>

### 5.4 Smoke testing
<Smoke suite: n tests, runtime Xs, result.>

💡 **What this tells us:** <whether each new build is basically stable, and whether there's a quick gate to catch "showstopper" breakages.>

### 5.5 Regression testing
<Full suite re-run after changes/fixes: result. New regression tests added for: DEF-…>

💡 **What this tells us:** <whether recent changes broke anything that used to work, and how well the suite protects against it in future.>

### 5.6 Black-box test design highlights
| Feature | Technique | Partitions / boundaries / rules | Result |
|---|---|---|---|
| <qty field 1-10> | EP + BVA | 0, 1, 2, 9, 10, 11, "abc" | <11 accepted → DEF-001> |

💡 **What this tells us:** <how the system handles edge and invalid inputs that real users will eventually type.>

### 5.7 Performance testing <or "Not run: reason">
| Type | Target | Load | p50 | p95 | Throughput | Errors |
|---|---|---|---|---|---|---|
| Load | <local endpoint> | <n users / req> | <ms> | <ms> | <req/s> | <%> |

💡 **What this tells us:** <whether it stays fast and stable under expected use, and where the first bottleneck is.>

### 5.8 Security testing <or "Not run: reason">
| Principle | Check | Result |
|---|---|---|
| Confidentiality | secrets in repo / logs | <ok / found> |
| Integrity | input validation, injection | <ok / issue> |
| Authentication & authorization | protected routes, cross-user access | <ok / issue> |
| Availability | input size limits, timeouts, rate limits | <ok / issue> |
| Non-repudiation | audit logging of key actions | <ok / missing> |
| Dependencies | <npm audit / pip-audit …> | <n vulns: critical/high/…> |

💡 **What this tells us:** <how exposed users' data and the system are to misuse, in plain terms.>

### 5.9 Acceptance testing / UAT (validation: "are we building the right product?")
| Requirement / feature (from README or spec) | Test case | Status |
|---|---|---|
| <REQ-1: users can export CSV> | UAT001 | <pass / fail / manual: needs a human> |

Requirement coverage: <x of y requirements have at least 1 test>.

💡 **What this tells us:** <whether the product does what it promises to its users, not just whether the code runs without errors (absence-of-errors fallacy).>

## 6. Defect report (defect management)
| ID | Title | Module | Severity | Priority | Status | Root-cause source |
|---|---|---|---|---|---|---|
| DEF-001 | <qty 11 accepted> | <path> | S2 | P1 | Open | implementation |

Summary: <n> found · <n> fixed and verified · <n> open. Details (steps, expected vs actual,
suggested fix) are below the table or in `DEFECTS.md`.

💡 **What this tells us:** <how many real problems exist, how serious they are, and where they come from.>

## 7. Metrics
| Metric | Value | Meaning |
|---|---|---|
| Pass rate | <x%> | <one line> |
| Line / branch coverage | <x% / y%> | <one line> |
| Requirement coverage | <x/y> | <one line> |
| Defect density | <n per KLOC, worst module: …> | <one line> |
| Defect removal efficiency | <x% or "not measured"> | <one line> |

💡 **What this tells us:** <overall confidence level in one sentence.>

## 8. Exit criteria check
| Criterion | Target | Actual | Met? |
|---|---|---|---|
| Open S1/S2 defects | 0 | <n> | ✅/❌ |
| Pass rate | ≥ 95% | <x%> | ✅/❌ |
| Branch coverage on high-risk modules | ≥ 70% | <x%> | ✅/❌ |
| Every requirement has a test | 100% | <x%> | ✅/❌ |

**Verdict:** <🟢/🟡/🔴> because <reason>.

💡 **What this tells us:** <whether it's safe to release or hand over now, and what must happen first if not.>

## 9. What was NOT tested (principle: testing shows presence, not absence, of defects)
- <area>: <why>, <risk this leaves>

## 10. How to improve 🚀
Tips in priority order. Each one: **what to do · where · why (principle)**.

**P1: do now**
1. <e.g. Fix DEF-001: reject quantities above 10 in `order/validate.py:23` · Why: S2 bug users can hit today.>
2. <…>

**P2: do this sprint**
3. <e.g. Raise branch coverage in `payments/` from 48% to 75% with basis-path tests for `apply_discount()` (V(G)=9) · Why: defect cluster.>
4. **Early testing:** <e.g. add a GitHub Actions workflow that runs the smoke suite on every push, and a pre-commit hook for the linter · Why: bugs caught earlier are cheaper.>

**P3: keep improving**
5. **Beat the pesticide paradox:** <e.g. review old tests each release; add property-based or fuzz tests for the parser · Why: the same tests stop finding new bugs.>
6. <e.g. Write acceptance tests for the 3 README features with no test · Why: absence-of-errors fallacy.>
7. <e.g. Track DRE: label bugs found after release so testing quality can be measured.>

**How to run these tests yourself**
```bash
<exact commands: install, run all tests, coverage, smoke only>
```
