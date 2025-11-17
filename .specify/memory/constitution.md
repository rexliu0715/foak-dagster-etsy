<!--
Sync Impact Report:
- Version change: 1.6.0 → 1.6.1
- Modified principles: XII. API Tool Usage Standards → XII. External API Information Verification Standards
- Added sections: None
- Removed sections: None
- Templates requiring updates: ✅ plan-template.md, ✅ tasks-template.md
- Follow-up TODOs: None
-->

# Foak-Dagster Constitution

## Core Principles

### I. Keep It Simple, Stupid (KISS)

Code and designs MUST be simple rather than complex. Favor readability and straightforward solutions over clever ones. Systems should be easy to understand, modify, and maintain. Simplicity enables faster development, fewer bugs, and better team collaboration.

**Rationale**: Simple code reduces cognitive load, accelerates onboarding, and minimizes the introduction of defects during maintenance and extensions.

### II. Single Responsibility Principle (SRP) with Detailed Naming Conventions

Every module, class, function, and component MUST have a single, well-defined responsibility. Names MUST be explicit, descriptive, and follow established naming conventions that clearly communicate purpose and intent. No ambiguous abbreviations or generic names allowed.

**Naming Conventions**:
- Functions/Methods: verb_noun_pattern (e.g., `process_user_data`, `validate_email_format`)
- Classes: PascalCase with descriptive context (e.g., `UserAuthenticationService`, `DataPipelineValidator`)
- Variables: snake_case with type/domain context (e.g., `user_email_string`, `pipeline_config_dict`)
- Files: kebab-case matching primary content (e.g., `user-authentication.py`, `data-pipeline-validator.py`)

**Rationale**: Clear responsibilities and explicit names create self-documenting code that reduces the need for excessive comments and enables rapid understanding by team members.

### III. Don't Repeat Yourself (DRY)

Every piece of knowledge MUST have a single, unambiguous, authoritative representation within a system. Duplicate code, logic, or configuration MUST be eliminated through proper abstraction, extraction, and modularization. Shared functionality MUST be centralized.

**Rationale**: Eliminating duplication reduces maintenance burden, ensures consistency across the codebase, and prevents bugs that arise from updating only one instance of duplicated logic.

### IV. You Aren't Gonna Need It (YAGNI)

Do NOT add functionality until it is necessary. Implement features, code, and infrastructure ONLY when there is a clear, demonstrated requirement. Avoid premature optimization and speculative development based on hypothetical future needs.

**Rationale**: Unimplemented features are free. Every line of code adds maintenance overhead, complexity, and potential bugs. Build only what is needed now, not what might be needed later.

### V. Production Data Accuracy

All data processing pipelines MUST guarantee production data accuracy through comprehensive validation, error handling, and data quality checks. Data transformations MUST be idempotent, traceable, and include sufficient logging to identify and resolve data discrepancies.

**Requirements**:
- All input data MUST be validated against schemas and business rules
- Data transformations MUST be reversible or include audit trails
- Errors and anomalies MUST be logged with sufficient context for debugging
- Critical data quality metrics MUST be monitored and alerted
- Data lineage MUST be traceable from source to destination

**Rationale**: In production environments, data accuracy directly impacts business decisions and system reliability. Comprehensive validation and monitoring ensure trust in data processing results and enable rapid issue resolution.

### VI. Modification-First Development

Development MUST proceed by modifying existing functionality before creating new components. Extensions and enhancements MUST be built upon existing patterns and infrastructure. New abstractions MUST be justified through demonstrated reuse across multiple use cases.

**Development Workflow**:
1. Analyze existing components for modification opportunities
2. Extend current functionality to accommodate new requirements
3. Create new components only when modification is insufficient or inappropriate
4. Document modification rationale and limitations
5. Refactor when modification complexity exceeds new component creation cost

**Rationale**: Modifying existing code maintains architectural consistency, reduces system complexity, and leverages proven patterns. This approach prevents unnecessary abstraction proliferation and ensures coherent system evolution.

### VII. Zero Hallucination Compliance with Mandatory Fact-Checking

All technical claims, database fields, API endpoints, data structures, code examples, library usage patterns, and implementation decisions MUST be fact-checked against authoritative sources before implementation. No fake, assumed, or hallucinated data is allowed under any circumstances.

**Zero Hallucination Requirements**:
- All database fields, API endpoints, and data structures verified through Context7 research
- No fake or assumed data allowed in any artifact
- All library API usage MUST be verified against official documentation
- Code examples MUST be tested and confirmed to work as documented
- Technical specifications MUST be cross-referenced with authoritative sources
- Compatibility statements MUST be validated across target environments
- External dependencies MUST be vetted for security and maintenance status
- Every technical claim, field, and endpoint validated against authoritative sources
- ALL outputs must be fact-checked via Context7 before approval
- Any identified fake information has been removed from all artifacts

**Output Validation Process**:
- Every technical claim requires source verification
- Database schemas must match actual implementations
- API endpoints must be tested and confirmed to exist
- Data structures must be validated against real implementations
- Code examples must execute without modification
- Documentation references must link to existing sources

**Rationale**: Hallucinated technical information leads to implementation failures, security vulnerabilities, and wasted development effort. Zero tolerance for fake data ensures reliability and prevents costly mistakes.

### VIII. Context7 Research Protocol with Double-Check Verification

All research activities for technology selection, code patterns, library documentation, and implementation approaches MUST use Context7 research methodology with mandatory double-check verification for critical technical decisions. Context7 research encompasses comprehensive investigation across multiple authoritative sources to ensure complete understanding.

**Context7 Research Process**:
1. **Primary Sources**: Official documentation, API references, and specification documents
2. **Secondary Sources**: Official tutorials, examples, and best practice guides
3. **Community Sources**: Stack Overflow, GitHub issues, community forums (verified answers only)
4. **Expert Sources**: Conference talks, technical blogs from recognized experts
5. **Comparative Sources**: Alternative solutions and competitive analysis
6. **Historical Sources**: Version history, deprecation notices, migration guides
7. **Practical Sources**: Real-world implementations, case studies, production usage patterns

**Double-Check Verification Requirements**:
- Critical technical decisions require Context7 double-checking before approval
- Research MUST be documented with sources and timestamps
- Conflicting information MUST be resolved through additional investigation
- Implementation decisions MUST reference the specific research that informed them
- Research findings MUST be reviewed and validated by at least one other team member
- All sources MUST be current and relevant to the specific use case context
- Verification process must be repeated for any conflicting or ambiguous information
- Hallucination cleanup must be performed for any identified fake information

**Critical Decision Criteria**:
Decisions requiring double-check verification include:
- Database schema definitions
- API endpoint specifications
- Library version selections
- Security implementations
- Integration patterns
- Data structure definitions

**Rationale**: Comprehensive research with double-check verification prevents implementation mistakes, ensures optimal technology choices, and provides documented rationale for technical decisions. The double-check process eliminates hallucinations and ensures accuracy.

### IX. Simplified Parameter Validation

All parameter validation MUST be simple, consistent, and reusable across the application. Validation logic MUST be centralized using decorators or middleware to eliminate duplication and maintain consistency.

**Validation Requirements**:
- Use simple validation functions with clear, single responsibilities
- Implement validation through decorators or middleware where possible
- Create reusable validation components for common patterns (email, phone, dates, etc.)
- Validation errors MUST be consistent in format and messaging
- Complex validation rules MUST be broken down into simple, composable functions
- Validation MUST fail fast with clear error messages
- Custom validation logic MUST be documented with examples

**Validation Patterns**:
- **Type Validation**: Basic type checking and conversion
- **Format Validation**: Regex patterns for emails, URLs, phone numbers
- **Range Validation**: Numeric ranges, string lengths, date ranges
- **Business Rule Validation**: Application-specific validation logic
- **Dependency Validation**: Cross-field validation requirements

**Rationale**: Simplified parameter validation reduces code duplication, ensures consistent user experience, and makes validation logic easier to maintain and extend across the application.

### X. Unified Error Handling

All error handling MUST follow a unified approach across the application. Errors MUST be categorized, logged consistently, and presented to users with appropriate messaging and resolution guidance.

**Error Handling Requirements**:
- Use a centralized error handling system with consistent error formats
- Implement error categorization (validation, business, system, security errors)
- All errors MUST be logged with sufficient context for debugging
- Error messages MUST be user-friendly and actionable where appropriate
- Implement error recovery mechanisms where feasible
- Use standard HTTP status codes for API responses
- Internal errors MUST be sanitized before user display
- Critical errors MUST trigger appropriate alerts and notifications

**Error Categories**:
- **Validation Errors**: Input validation failures (400 Bad Request)
- **Authentication Errors**: User authentication failures (401 Unauthorized)
- **Authorization Errors**: Permission access failures (403 Forbidden)
- **Resource Errors**: Resource not found or unavailable (404 Not Found)
- **Business Logic Errors**: Application rule violations (422 Unprocessable Entity)
- **System Errors**: Infrastructure or service failures (500 Internal Server Error)

**Error Response Format**:
```json
{
  "error": {
    "type": "ValidationError",
    "message": "User-friendly description",
    "code": "INVALID_EMAIL_FORMAT",
    "details": {"field": "email", "value": "invalid-email"},
    "timestamp": "2025-01-17T10:30:00Z",
    "request_id": "req_123456"
  }
}
```

**Rationale**: Unified error handling provides consistent user experience, simplifies debugging, ensures proper security practices, and enables effective monitoring and alerting across the application.

### XI. Essential Functions Only

Only necessary functions MUST exist in the codebase. No redundant code, unused functions, or duplicate implementations are allowed. Every function MUST serve a specific, demonstrated purpose and be actively used by the application.

**Function Requirements**:
- Every function MUST have at least one active caller or usage
- No duplicate functionality across different functions
- Functions with similar logic MUST be consolidated into a single implementation
- Dead code and unused imports MUST be eliminated
- Wrapper functions MUST provide meaningful additional value
- Utility functions MUST be genuinely reusable across multiple contexts
- No "just in case" functions for hypothetical future needs

**Code Elimination Criteria**:
- Functions with zero references or callers
- Duplicate implementations with identical or nearly identical logic
- Functions that only call another function without adding value
- Unused parameters, variables, or conditional branches
- Redundant validation or error handling logic
- Commented-out code blocks
- Debug or development-only functions in production code

**Function Validation Process**:
1. **Usage Analysis**: Verify each function has active references
2. **Duplication Detection**: Identify and consolidate similar functions
3. **Purpose Verification**: Confirm each function provides unique value
4. **Dependency Mapping**: Ensure all function relationships are necessary
5. **Regular Cleanup**: Schedule periodic code review for removal

**Rationale**: Redundant code increases maintenance burden, creates confusion, and introduces potential bugs. Essential functions only ensures a lean, maintainable codebase where every line of code serves a purpose.

### XII. External API Information Verification Standards

All Claude Code verification and validation of external API information, particularly for Etsy API data structures, endpoints, and response formats, MUST use `jq` for JSON processing and analysis. This principle applies specifically to information verification activities, not application implementation code.

**Claude Code Verification Requirements**:
- `jq` MUST be used for parsing and analyzing JSON responses from external APIs during verification
- API structure validation MUST use `jq` filters rather than manual inspection or string manipulation
- JSON data analysis during research MUST be performed through `jq` for accuracy and reliability
- API response format verification MUST include `jq`-based validation of structure and content
- Tool usage for verification MUST be consistent across all external API research activities

**Etsy API Verification Standards**:
- All Etsy API information verification MUST use `jq` for JSON structure analysis
- Etsy API endpoint validation MUST use `jq` to verify response formats and data types
- Etsy API schema verification MUST be performed through `jq` filters and validation
- Error handling in verification MUST account for API response variations using `jq` error detection
- API documentation verification MUST cross-reference actual `jq`-processed responses

**Verification Process Patterns**:
- Use `jq` for field existence verification: `jq 'has("data") and has("pagination")'`
- Use `jq` for data type validation: `jq '.items[] | .price | numbers'`
- Use `jq` for structure analysis: `jq '. | keys'` to understand response organization
- Use `jq` for content validation: `jq '.results[] | select(.title != null)'`
- Combine `jq` with Context7 research for comprehensive API validation

**Claude Code Implementation Distinction**:
- This principle applies to Claude Code verification and research activities only
- Application implementation code (Dagster pipelines, etc.) may use appropriate programming language tools
- The focus is on ensuring accurate API information during development and verification phases
- Verification results MUST be documented with `jq` commands used and validation outcomes

**Rationale**: Using `jq` for Claude Code verification ensures consistent, accurate, and reproducible analysis of external API information. Manual inspection of JSON responses is error-prone and inconsistent, while `jq` provides reliable, queryable analysis specifically designed for JSON structures, enabling precise verification of API specifications and responses during development activities.

## Development Standards

### Code Quality Requirements

All code MUST adhere to the twelve core principles above. Code reviews MUST validate compliance with these principles. Violations MUST be explicitly justified with technical rationale.

### Documentation Standards

Documentation MUST exist only when necessary to clarify complex business logic or non-obvious implementation details. Code should be self-documenting through clear naming and simple structure. Data pipeline documentation MUST include data flow diagrams and validation rules. All technical claims in documentation MUST be fact-checked according to Zero Hallucination Compliance standards.

### Research Standards

All technical research MUST follow the Context7 Research Protocol with Double-Check Verification. Research documentation MUST include complete source references, validation outcomes, and verification attestations. Implementation decisions MUST be traceable to specific research findings and must pass double-check verification.

### Output Validation Standards

All technical outputs MUST undergo validation before approval:
- Database schemas verified against actual implementations
- API endpoints tested for existence and functionality
- Code examples validated through execution
- Documentation references confirmed to be current
- Security implementations vetted through authoritative sources

### Validation Standards

All parameter validation MUST follow Simplified Parameter Validation principles:
- Use centralized validation decorators or middleware
- Implement consistent validation patterns across all endpoints
- Validation errors MUST follow unified error response format
- Custom validation logic MUST be reusable and documented

### Error Handling Standards

All error handling MUST follow Unified Error Handling principles:
- Implement centralized error handling with consistent categorization
- Use standard error response formats across all APIs
- Log all errors with sufficient context for debugging
- Sanitize error messages for user consumption
- Implement appropriate alerting for critical errors

### Code Efficiency Standards

All code MUST follow Essential Functions Only principles:
- Every function MUST have demonstrated usage and purpose
- No redundant or duplicate implementations allowed
- Dead code and unused imports MUST be eliminated
- Regular code reviews for function necessity validation
- Wrapper functions MUST provide meaningful additional value

## Governance

This constitution supersedes all other coding practices, style guides, and development guidelines. Amendments require:
1. Documented proposal with clear justification
2. Team review and approval
3. Version update following semantic versioning
4. Update of all dependent templates and documentation

All pull requests MUST verify constitutional compliance. Complexity MUST be justified against these principles. Use `CLAUDE.md` for runtime development guidance that aligns with constitutional principles.

**Version**: 1.6.1 | **Ratified**: 2025-01-17 | **Last Amended**: 2025-11-17