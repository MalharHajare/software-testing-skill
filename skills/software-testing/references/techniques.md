# Test Design Techniques

## White-box (structural / glass-box / clear-box)
The tester knows the code. Inputs: requirements, specs, design docs and source. Output:
coverage reports, uncovered code, defects and suggestions.

### Coverage criteria (weakest to strongest)
| Criterion | Ensures | Minimum cases for `if x>0 … ; if y>0 …` |
|---|---|---|
| Statement | every executable line runs at least once | 1 (x=1, y=1) |
| Branch / decision | every true/false outcome of every decision runs | 2 (x=1,y=1 and x=-1,y=-1) |
| Condition | every individual boolean sub-condition is true and false | for `X==0 \|\| Y==0`: (0,55), (5,0), plus a both-false case |
| Multiple condition | every combination of sub-condition outcomes | for `X==0 \|\| Y==0`: (0,0), (0,5), (55,0), (55,5) |

Report statement and branch coverage from tooling. For critical decisions with compound
conditions, write condition or multiple-condition cases by hand.

### Basis path testing
1. Draw the **control flow graph** (CFG): nodes are statements or blocks, edges are
   control transfers. A *decision node* has more than one outgoing edge; a *junction node*
   has more than one incoming edge; a *region* is an area bounded by edges (the outside
   counts as one).
2. Compute **cyclomatic complexity** V(G). All three formulas give the same number:
   - V(G) = E − N + 2 (edges − nodes + 2)
   - V(G) = P + 1 (P = number of predicate/decision nodes)
   - V(G) = number of regions
3. List V(G) **independent paths** (each adds at least one new edge).
4. Design one test case per path. V(G) is the minimum number of tests for full branch
   coverage of that function.

Rule of thumb for the report: V(G) 1-10 simple, 11-20 moderate risk, 21-50 high risk,
above 50 untestable (refactor).

### Loop testing
- **Simple loop** (max n): skip it (0), 1 pass, 2 passes, m passes (m<n), n−1, n, n+1 passes.
- **Nested loops**: set all loops to minimum; run simple-loop tests on the innermost; work outward.
- **Concatenated loops**: if independent, simple-loop tests on each; if dependent, treat as nested.
- Errors cluster at loop starts and ends (off-by-one).

### Graph-based testing
1. Build a graph model: control flow graph, data flow graph (CFG + defs/uses),
   dependency graph, or cause-effect graph.
2. Identify test requirements (TR): nodes, edges, paths, or def-use pairs to cover.
3. Select test paths that cover the TRs.
4. Derive test data so those paths execute.
- *Control-flow testing* covers nodes, edges and paths.
- *Data-flow testing* covers **def → use** (du-paths): every place a variable is
  defined should reach each of its uses. This finds used-before-set and overwritten-before-use bugs.
- Use it for state machines, parsers, workflows and complex business rules.

**Pros:** finds hidden logic defects, gives measurable coverage, can show dead or unoptimized code.
**Cons:** needs the code and programming skill; can't find *missing* features (only tests
code that exists); tests must be rewritten when code is redesigned; the tester may be biased by knowing the internals.

## Black-box (behavioural)
The tester works from the specification without the internals, from the user's point of view.

### Equivalence partitioning (EP)
Split the input domain into classes that behave the same; test **one value per class**.
Example (pizza order box, valid 1-10, error for 11-99):
classes `<1` (invalid), `1-10` (valid), `11-99` (invalid, "Only 10 Pizza can be ordered"),
plus non-numeric and empty. Cases: 0, 5, 50, "abc", "".

### Boundary value analysis (BVA)
Bugs live at the edges. For a range [min, max] test min−1, min, min+1, max−1, max, max+1.
Pizza: 0, 1, 2, 9, 10, 11 (and 99/100 for the upper invalid edge). For a range 10-100: 9, 10, 11, 99, 100, 101.
Combine EP and BVA: one mid-value per class plus the edges.

### Cause-effect graphing → decision table
1. List causes (input conditions) and effects (outputs or actions).
2. Link them with boolean logic (AND/OR/NOT).
3. Convert to a decision table (one column per rule).
4. Each rule becomes a test case.
Use it for business rules with several interacting conditions (discounts, permissions, eligibility).

### Other black-box approaches
- **Syntax-driven**: for inputs defined by a grammar (compilers, parsers, DSLs, config
  formats), exercise every grammar rule at least once, plus malformed input.
- **Requirement-based**: one or more tests per stated requirement (README features, SRS, user stories). Build a traceability matrix.
- **Compatibility**: same tests across OS, browsers, runtime versions and devices (CI matrix).
- **Functional** (does it meet functional requirements), **regression** (new code
  didn't break old features), **non-functional** (performance, usability, scalability).

**Pros:** no code knowledge needed; user's perspective; good for large systems; finds spec ambiguity.
**Cons:** may repeat tests; needs clear specs; can't see control-structure errors; some paths stay untested.

## Choosing techniques quickly
| Situation | Use |
|---|---|
| Numeric or length ranges, form fields, limits | EP + BVA |
| Several conditions decide an outcome | Decision table (cause-effect) |
| Function with many branches (V(G) > 5) | Basis path + branch coverage |
| Loops, pagination, batching, retries | Loop testing |
| State machine or workflow | Graph-based (state/transition, du-paths) |
| Parser or DSL | Syntax-driven + fuzz |
| User-facing feature list | Requirement-based + acceptance scenarios |
