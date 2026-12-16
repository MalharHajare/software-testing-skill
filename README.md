# 🧪 Software Testing Skill

An AI agent skill that tests **any** project the way a software testing course teaches it.
It uses the 7 testing principles, the V-model, verification & validation, white-box and
black-box techniques, defect management and test metrics, and finishes with a report a
student or a non-tester can understand.

> Just ask: **"test my project"**, **"make a test plan"**, **"write test cases for the login module"**
> or **"run a QA pass and give me a report"**.

## What it does

| Step | What happens | Course concept |
|---|---|---|
| 1. Analyze the product | Reads the code, stack, existing tests and CI | Testing is context dependent |
| 2. Assess risk | Finds fragile files from git history and complexity | Exhaustive testing is impossible · Defect clustering (80/20) |
| 3. Test plan | Writes a one-screen `TEST_PLAN.md` | IEEE 829 test plan · Exit and suspension criteria |
| 4. Static review | Reviews risky code before running it | Verification: *"Are we building the product right?"* |
| 5. Design test cases | Picks techniques on purpose | Statement/branch/condition coverage · Basis path (cyclomatic complexity) · Loop testing · Equivalence partitioning · Boundary values · Decision tables · Graph-based testing |
| 6. Execute by level | Writes and runs tests in your existing framework | Unit · Integration (top-down/bottom-up) · System · Smoke · Regression · Performance · Security · Acceptance (UAT) |
| 7. Defect management | Logs each bug with severity and priority | Discover → categorize → fix → verify → close → report |
| 8. Report | Writes `TEST_REPORT.md` | Metrics · When to stop testing · Validation: *"Are we building the right product?"* |

### The report
- Every section has a **💡 What this tells us** line: 1-2 plain sentences on what the result means for *your* project.
- A clear verdict: 🟢 **Ready** · 🟡 **Ready with risks** · 🔴 **Not ready**.
- It ends with **🚀 How to improve**: prioritized (P1/P2/P3) tips, each with *what to do, where, and why*.
- It's honest: anything not run or not measured is labelled that way and never made up.

## Install

### Option A: as a plugin (recommended)
In your agent:
```
/plugin marketplace add MalharHajare/software-testing-skill
/plugin install software-testing@software-testing-skill
```

### Option B: copy the skill folder
```bash
git clone https://github.com/MalharHajare/software-testing-skill.git
mkdir -p ~/.claude/skills
cp -r software-testing-skill/skills/software-testing ~/.claude/skills/
```
To use it in a single project only, copy it to `<project>/.claude/skills/` instead.

## Repository layout
```
software-testing-skill/
├── .claude-plugin/
│   ├── plugin.json            # plugin manifest
│   └── marketplace.json       # lets people install with /plugin
├── skills/software-testing/
│   ├── SKILL.md               # the 8-step workflow the skill follows
│   ├── references/
│   │   ├── principles.md      # 7 principles + V&V, goals, defect sources
│   │   ├── techniques.md      # white-box, black-box, graph-based design
│   │   ├── levels-and-types.md# V-model, levels, smoke/regression, perf, security
│   │   └── defects-and-metrics.md # defect lifecycle, severity, metrics, exit criteria
│   ├── templates/
│   │   ├── test-plan.md
│   │   ├── test-case.md
│   │   └── report.md          # the explained report with improvement tips
│   └── scripts/
│       └── hotspots.sh        # finds defect-cluster candidates from git history (read-only)
├── LICENSE
└── README.md
```

## Safety
- Read-only analysis by default. It doesn't change your production code unless you ask it to fix bugs.
- Performance and security checks run **only** against local or dev environments you own.
- It never weakens or deletes existing tests to make them pass.

## Works with
Any language with a test runner, for example pytest, Jest/Vitest, JUnit, Go `testing`,
`cargo test`, XCTest/Swift Testing and RSpec. It uses what your project already has.

## Credits
Based on the topics of a university *Software Testing* syllabus (Unit IV: testing concepts
and strategies).

## License
MIT
