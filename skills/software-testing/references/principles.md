# The 7 Principles of Software Testing and how to apply them

Each principle states what it means and what the skill does because of it.

## 1. Exhaustive testing is not possible
You can never try every input and every path ("there is always one more bug").
Aim for the *optimal* amount of testing based on **risk assessment**.
- **Apply:** rank modules by risk (Step 2) and test the riskiest parts deepest. Ask
  "which operation is most likely to make this fail?" (for an OS, opening many apps at once
  means multitasking is high risk).

## 2. Defect clustering (Pareto: 80/20)
A small number of modules contain most of the defects.
- **Apply:** use git churn, size and complexity (`scripts/hotspots.sh`) plus past bug
  fixes to find clusters. Spend extra test design effort there. In the report, name the clusters.

## 3. Pesticide paradox
Running the same tests over and over stops finding new bugs, just as pests become immune
to the same pesticide.
- **Apply:** don't only re-run the existing suite. Add new techniques (boundaries, decision
  tables, property-based or fuzz tests), and review and revise old tests. Always give a
  "refresh your tests" tip in the report.

## 4. Testing shows the presence of defects, not their absence
Testing can show bugs exist; it cannot prove there are none.
- **Apply:** a green suite is not "bug-free". The report must list what was *not* tested
  and how much coverage is missing.

## 5. Absence-of-errors fallacy
Software that is 99% bug-free is still useless if it doesn't meet the user's real needs.
Testing the wrong requirements is wasted effort.
- **Apply:** include validation (acceptance and requirement-based tests) and not only
  verification. Check the README and the stated features against what the code really does.

## 6. Early testing
Start testing as early as possible in the SDLC; defects found in requirements or design are
far cheaper to fix than defects found in production.
- **Apply:** recommend CI on every push, pre-commit hooks, writing tests alongside or before
  code (TDD), and reviewing requirements and designs. Give at least one early-testing tip.

## 7. Testing is context dependent
Approach, techniques and test types depend on the application domain.
- E-commerce: functionality, payment processing, UI/UX, load.
- ATM or banking: security, transaction accuracy, reliability, hardware integration.
- **Apply:** Step 1 picks the 3-5 quality attributes that matter for *this* project, and
  the test mix follows them. Not every project needs load or security testing at the same depth.

---

## Supporting concepts

**Verification vs Validation**
- Verification: *"Are we building the product right?"* Reviews, inspections, static
  analysis, unit and integration tests against the design.
- Validation: *"Are we building the right product?"* Acceptance, usability and
  requirement-based tests against user needs.

**Goals of testing**
- Short term: find errors, gaps and missing requirements; meet performance expectations;
  make sure the product does **not** do what it is not supposed to do.
- Long term: quality, customer satisfaction, risk management.

**Why we test (the "need")**: customer confidence, adaptability across
devices/OS/browsers, finding errors, avoiding extra cost, faster delivery (test in
parallel with development), avoiding security risk, and optimizing business (brand,
lower support cost).

**Sources of defects**: requirements (wrong, incomplete or inconsistent), design flaws,
implementation mistakes, support systems (tools, compilers), inadequate testing, and
evolution (new bugs introduced while fixing old ones, growing complexity).
Use these as categories for root-cause notes in the report.

**Error → Fault → Failure**: a human *error* puts a *fault* (defect) into the code, which
may cause a *failure* at runtime. Catch errors as early as possible.
