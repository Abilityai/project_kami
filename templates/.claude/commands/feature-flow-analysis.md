# Feature Flow Analysis Command

## Purpose
Analyze a feature's complete vertical slice from frontend to database and external services, documenting all interconnected and chained elements in a single, comprehensive flow document.

## Command Usage
When user requests: "Analyze [feature name] flow" or "Create feature flow for [feature name]"

## Analysis Process

### 1. Identify All Components
- **Frontend:** UI components, pages, forms, user interactions
- **State Management:** Stores, hooks, context providers
- **API Calls:** Service functions, endpoints called, request/response formats
- **Backend Endpoints:** Routes, controllers, middleware
- **Business Logic:** Services, validators, transformers
- **Database:** Tables accessed, queries executed, relationships traversed
- **Background Jobs:** Schedulers, workers, async tasks triggered
- **External Services:** Third-party APIs called, webhooks, integrations
- **Events/Messages:** Real-time updates, pub/sub, notifications

### 2. Trace Execution Flow
Follow the complete chain from user action through all system layers to data persistence and any side effects.

### 3. Document in Standard Format

## Output Format

```markdown
# [Feature Name] Flow

**Last Updated:** YYYY-MM-DD HH:MM:SS

## Overview
Brief description of what this feature does from a user perspective.

## User Story
As a [role], I want to [action] so that [benefit].

## Entry Points
- Where the feature is triggered (UI button, API endpoint, scheduled job, etc.)

## Frontend Layer

### Components
- **Component Name** (`path/to/component.tsx`)
  - Purpose: What it renders/does
  - State: What state it manages
  - Events: What user interactions it handles

### State Management
- **Store/Hook:** Name and location
- **State Shape:** Key data structures
- **Actions/Mutations:** State changes triggered

### API Calls
- **Function:** `serviceName.methodName()`
- **Endpoint:** `POST /api/endpoint`
- **Request Payload:**
```json
{
  "key": "value"
}
```
- **Response:**
```json
{
  "result": "data"
}
```

## Backend Layer

### Endpoints
- **Route:** `POST /api/endpoint`
- **Router:** `routers/module.py`
- **Handler:** `function_name()`
- **Middleware:** Authentication, validation, etc.

### Business Logic
- **Service:** `services/service_name.py`
- **Functions:** Key business logic functions
- **Validations:** Input validation, business rules
- **Transformations:** Data mapping, formatting

### External Service Calls
- **Service:** Name of external API/service
- **Purpose:** Why it's called
- **Endpoint:** External API endpoint
- **Data Flow:** What data is sent/received

## Data Layer

### Database Operations

#### Tables Accessed
1. **Table Name** (`schema.table_name`)
   - **Operation:** INSERT/UPDATE/DELETE/SELECT
   - **Columns:** Affected columns
   - **Query Pattern:**
   ```sql
   SELECT columns FROM table WHERE condition
   ```

#### Relationships Traversed
- Table1 → Table2 (via foreign_key)
- Join patterns used

#### Transactions
- Transaction boundaries
- Rollback conditions

### Data Validation
- Database constraints enforced
- Triggers fired
- Cascade operations

## Background Processing

### Async Jobs Triggered
- **Job Name:** Background task name
- **When:** Trigger condition
- **What:** What the job does
- **Duration:** Expected runtime

### Scheduled Tasks
- **Scheduler:** Cron/celery task
- **Frequency:** When it runs
- **Dependencies:** What it depends on

## Side Effects

### Notifications
- Emails sent
- In-app notifications
- Push notifications

### Webhooks
- External webhooks called
- Event payloads

### State Changes
- Session updates
- Cache invalidation
- Other system state affected

## Error Handling

### Validation Errors
- Frontend validation
- Backend validation
- Error messages shown to user

### Exception Handling
- Try-catch blocks
- Rollback strategies
- Error logging
- User feedback

### Failure Scenarios
- What happens when external service fails
- Database transaction failures
- Recovery mechanisms

## Security Considerations

### Authentication
- Auth checks performed
- Token validation

### Authorization
- Permission checks
- Role-based access control
- Row-level security (RLS) policies

### Data Protection
- Sensitive data handling
- Encryption at rest/transit
- PII considerations

## Performance Considerations

### Bottlenecks
- Slow queries
- N+1 query patterns
- Heavy computations

### Optimizations
- Caching strategies
- Query optimization
- Lazy loading

### Scalability
- Concurrent request handling
- Rate limiting
- Resource usage

## Dependencies

### Internal
- Other features this depends on
- Shared services/utilities

### External
- Third-party libraries
- External APIs
- Environment requirements

## Testing Scenarios

### Happy Path
1. User action
2. Expected system behavior
3. Expected result

### Edge Cases
- Empty data
- Maximum limits
- Boundary conditions

### Failure Cases
- Network failures
- Validation failures
- Authorization failures

## Monitoring & Observability

### Logs
- What gets logged
- Log levels used

### Metrics
- What metrics are tracked
- Performance indicators

### Alerts
- Error conditions that trigger alerts

## Related Flows
- Links to other feature flows that interact with this one
- Upstream/downstream dependencies

## Notes
Any additional context, gotchas, or important considerations.
```

## File Naming Convention
Save to: `memory/feature-flows/[feature-name-kebab-case].md`

## After Creating Flow Document
Update `memory/feature-flows.md` to add entry mapping feature name to this document.

