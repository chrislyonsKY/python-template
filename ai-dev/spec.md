# ai-dev/spec.md — {{ProjectName}}

> Requirements, acceptance criteria, and milestone breakdown.
> Updated as scope clarifies. Changes require a decision record if they affect architecture.

---

## Problem Statement

{{PROBLEM_STATEMENT}}

---

## Target Users

- **Primary**: {{PRIMARY_USER_DESCRIPTION}}
- **Secondary**: {{SECONDARY_USER_DESCRIPTION}}

---

## Functional Requirements

### Must Have (v{{VERSION}})

- [ ] {{REQ_1}}
- [ ] {{REQ_2}}
- [ ] {{REQ_3}}

### Should Have

- [ ] {{REQ_4}}
- [ ] {{REQ_5}}

### Won't Have (this version)

- {{OUT_OF_SCOPE_1}}
- {{OUT_OF_SCOPE_2}}

---

## Acceptance Criteria

### {{REQ_1}}

**Given** {{precondition}}
**When** {{action}}
**Then** {{expected_result}}

### {{REQ_2}}

**Given** {{precondition}}
**When** {{action}}
**Then** {{expected_result}}

---

## Technical Constraints

- Python >={{PYTHON_VERSION}} (Hatch-managed environment)
- Must work on macOS, Linux, Windows
- No hard dependency on GDAL system installation (use rasterio wheels)
- {{ADDITIONAL_CONSTRAINT}}

---

## Milestones

| Milestone | Scope | Target |
|---|---|---|
| v0.1.0 | Core {{feature_1}} | {{date}} |
| v0.2.0 | Add {{feature_2}} | {{date}} |
| v1.0.0 | Production-stable | {{date}} |

---

## Open Questions

- [ ] {{OPEN_QUESTION_1}} — blocking v{{VERSION}}
- [ ] {{OPEN_QUESTION_2}} — needs decision record
