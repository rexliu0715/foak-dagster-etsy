# Implementation Plan: [FEATURE]

**Branch**: `[###-feature-name]` | **Date**: [DATE] | **Spec**: [link]
**Input**: Feature specification from `/specs/[###-feature-name]/spec.md`

**Note**: This template is filled in by the `/speckit.plan` command. See `.specify/templates/commands/plan.md` for the execution workflow.

## Summary

[Extract from feature spec: primary requirement + technical approach from research]

## Technical Context

<!--
  ACTION REQUIRED: Replace the content in this section with the technical details
  for the project. The structure here is presented in advisory capacity to guide
  the iteration process.
-->

**Language/Version**: [e.g., Python 3.11, Swift 5.9, Rust 1.75 or NEEDS CLARIFICATION]  
**Primary Dependencies**: [e.g., FastAPI, UIKit, LLVM or NEEDS CLARIFICATION]  
**Storage**: [if applicable, e.g., PostgreSQL, CoreData, files or N/A]  
**Testing**: [e.g., pytest, XCTest, cargo test or NEEDS CLARIFICATION]  
**Target Platform**: [e.g., Linux server, iOS 15+, WASM or NEEDS CLARIFICATION]
**Project Type**: [single/web/mobile - determines source structure]  
**Performance Goals**: [domain-specific, e.g., 1000 req/s, 10k lines/sec, 60 fps or NEEDS CLARIFICATION]  
**Constraints**: [domain-specific, e.g., <200ms p95, <100MB memory, offline-capable or NEEDS CLARIFICATION]  
**Scale/Scope**: [domain-specific, e.g., 10k users, 1M LOC, 50 screens or NEEDS CLARIFICATION]

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

### KISS Compliance
- [ ] Solution is simpler than alternatives considered
- [ ] Code structure is easy to understand and modify
- [ ] No premature optimization or over-engineering

### SRP Compliance
- [ ] Each component has a single, well-defined responsibility
- [ ] Naming follows detailed conventions (verb_noun_pattern, PascalCase, etc.)
- [ ] No ambiguous abbreviations or generic names

### DRY Compliance
- [ ] No duplicate logic or code patterns
- [ ] Shared functionality is properly abstracted
- [ ] Configuration and data structures are centralized

### YAGNI Compliance
- [ ] Only implements features with demonstrated requirements
- [ ] No speculative functionality for "future needs"
- [ ] Infrastructure is minimal but sufficient

### Production Data Accuracy Compliance
- [ ] Data validation and quality checks are included
- [ ] Error handling provides sufficient context for debugging
- [ ] Data lineage is traceable from source to destination
- [ ] Idempotent transformations and audit trails are implemented

### Modification-First Development Compliance
- [ ] Existing components analyzed for modification opportunities
- [ ] New functionality extends current patterns when possible
- [ ] New components justified through demonstrated reuse requirements
- [ ] Modification rationale documented when complexity increases

### Zero Hallucination Compliance Compliance
- [ ] All database fields, API endpoints, and data structures verified through Context7 research
- [ ] No fake or assumed data allowed in any artifact
- [ ] All library API usage verified against official documentation
- [ ] Code examples confirmed to work as documented
- [ ] Technical specifications cross-referenced with authoritative sources
- [ ] External dependencies vetted for security and maintenance status
- [ ] Every technical claim, field, and endpoint validated against authoritative sources
- [ ] ALL outputs fact-checked via Context7 before approval
- [ ] Hallucination cleanup performed for any identified fake information
- [ ] Database schemas match actual implementations
- [ ] API endpoints tested for existence and functionality
- [ ] Data structures validated against real implementations
- [ ] Documentation references link to existing sources

### Context7 Research Protocol with Double-Check Verification Compliance
- [ ] Research includes all 7 context sources (Primary, Secondary, Community, Expert, Comparative, Historical, Practical)
- [ ] Critical technical decisions undergo Context7 double-checking before approval
- [ ] Research documented with sources and timestamps
- [ ] Conflicting information resolved through additional investigation
- [ ] Implementation decisions reference specific research findings
- [ ] Research findings reviewed and validated by team member
- [ ] Verification process repeated for conflicting or ambiguous information
- [ ] Critical decisions validated (schemas, APIs, libraries, security, integrations, data structures)

### Simplified Parameter Validation Compliance
- [ ] Validation implemented through decorators or middleware
- [ ] Simple validation functions with clear, single responsibilities
- [ ] Reusable validation components for common patterns (email, phone, dates, etc.)
- [ ] Validation errors consistent in format and messaging
- [ ] Complex validation rules broken down into simple, composable functions
- [ ] Validation fails fast with clear error messages
- [ ] Custom validation logic documented with examples

### Unified Error Handling Compliance
- [ ] Centralized error handling system with consistent error formats
- [ ] Error categorization implemented (validation, business, system, security errors)
- [ ] All errors logged with sufficient context for debugging
- [ ] Error messages user-friendly and actionable where appropriate
- [ ] Standard HTTP status codes used for API responses
- [ ] Internal errors sanitized before user display
- [ ] Critical errors trigger appropriate alerts and notifications
- [ ] Error response format matches standardized structure

### Essential Functions Only Compliance
- [ ] Every function has at least one active caller or usage
- [ ] No duplicate functionality across different functions
- [ ] Functions with similar logic consolidated into single implementation
- [ ] Dead code and unused imports eliminated
- [ ] Wrapper functions provide meaningful additional value
- [ ] No "just in case" functions for hypothetical future needs
- [ ] Function usage analysis completed for all implemented functions
- [ ] Duplicate implementations identified and consolidated

### External API Information Verification Standards Compliance
- [ ] jq is used for parsing and analyzing JSON responses from external APIs during verification
- [ ] API structure validation uses jq filters rather than manual inspection or string manipulation
- [ ] JSON data analysis during research is performed through jq for accuracy and reliability
- [ ] API response format verification includes jq-based validation of structure and content
- [ ] Tool usage for verification is consistent across all external API research activities
- [ ] Etsy API information verification uses jq for JSON structure analysis
- [ ] Etsy API endpoint validation uses jq to verify response formats and data types
- [ ] Etsy API schema verification is performed through jq filters and validation
- [ ] Error handling in verification accounts for API response variations using jq error detection
- [ ] API documentation verification cross-references actual jq-processed responses

## Project Structure

### Documentation (this feature)

```text
specs/[###-feature]/
├── plan.md              # This file (/speckit.plan command output)
├── research.md          # Phase 0 output (/speckit.plan command)
├── data-model.md        # Phase 1 output (/speckit.plan command)
├── quickstart.md        # Phase 1 output (/speckit.plan command)
├── contracts/           # Phase 1 output (/speckit.plan command)
└── tasks.md             # Phase 2 output (/speckit.tasks command - NOT created by /speckit.plan)
```

### Source Code (repository root)
<!--
  ACTION REQUIRED: Replace the placeholder tree below with the concrete layout
  for this feature. Delete unused options and expand the chosen structure with
  real paths (e.g., apps/admin, packages/something). The delivered plan must
  not include Option labels.
-->

```text
# [REMOVE IF UNUSED] Option 1: Single project (DEFAULT)
src/
├── models/
├── services/
├── cli/
└── lib/

tests/
├── contract/
├── integration/
└── unit/

# [REMOVE IF UNUSED] Option 2: Web application (when "frontend" + "backend" detected)
backend/
├── src/
│   ├── models/
│   ├── services/
│   └── api/
└── tests/

frontend/
├── src/
│   ├── components/
│   ├── pages/
│   └── services/
└── tests/

# [REMOVE IF UNUSED] Option 3: Mobile + API (when "iOS/Android" detected)
api/
└── [same as backend above]

ios/ or android/
└── [platform-specific structure: feature modules, UI flows, platform tests]
```

**Structure Decision**: [Document the selected structure and reference the real
directories captured above]

## Complexity Tracking

> **Fill ONLY if Constitution Check has violations that must be justified**

| Violation | Why Needed | Simpler Alternative Rejected Because |
|-----------|------------|-------------------------------------|
| [e.g., 4th project] | [current need] | [why 3 projects insufficient] |
| [e.g., Repository pattern] | [specific problem] | [why direct DB access insufficient] |
