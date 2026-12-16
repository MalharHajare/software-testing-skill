# Test Case Template

ID convention: `<AREA><NNN>`, e.g. `UT001` (unit), `IT001` (integration), `ST001` (system),
`SM001` (smoke), `PF001` (performance), `SC001` (security), `UAT001` (acceptance).

## Header (once per module)
| Project | Module | Reference document | Created by / date | Reviewed by / date | Executed by / date |
|---|---|---|---|---|---|
| <name> | <module> | <README / spec> | software-testing skill / <date> | <reviewer> | <who> / <date> |

## Cases
| ID | Description | Technique | Preconditions | Steps | Test data | Expected result | Actual result | Status | Requirement |
|---|---|---|---|---|---|---|---|---|---|
| UT001 | Order 1 pizza (lower valid boundary) | BVA | App started | 1. Enter qty 2. Submit | qty = 1 | Success message | As expected | Pass | REQ-ORDER-1 |
| UT002 | Order 11 pizzas (just above max) | BVA | App started | 1. Enter qty 2. Submit | qty = 11 | Error "Only 10 Pizza can be ordered" | Accepted order | **Fail → DEF-001** | REQ-ORDER-1 |
| UAT001 | Customer logs in with valid data | Requirement-based | Account exists | 1. Open site 2. Enter user ID 3. Enter password 4. Submit | valid test account | User is logged in | As expected | Pass | REQ-AUTH-1 |

Postconditions and error/exception conditions go in the Expected result column, or in a
"Comments" column if long.

## A good test case is
Accurate · Essential · Economical · Traceable (to a requirement) · Repeatable ·
Reusable · Neither too simple nor too complex · Has a real chance of catching an error.

## Mapping to code
When automated, put the case ID in the test name or docstring so the report can trace it:
`test_UT002_order_rejects_quantity_above_max`.
