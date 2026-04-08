# Event Taxonomy Reference

Naming conventions, event categories, property schemas, and governance rules for analytics event design.

## Table of Contents

1. [Naming Convention](#naming-convention)
2. [Event Categories](#event-categories)
3. [Property Schemas](#property-schemas)
4. [Event Versioning](#event-versioning)
5. [Data Types](#data-types)
6. [Taxonomy Governance](#taxonomy-governance)
7. [Common Event Patterns](#common-event-patterns)
8. [Privacy-Compliant Tracking](#privacy-compliant-tracking)

---

<instrumentation_layer>

## Naming Convention

### The `object_action` Pattern

Every event name follows the format: `object_action`

- **Object** (noun) — The thing being acted upon: `page`, `button`, `form`, `checkout`, `subscription`, `search`
- **Action** (past tense verb) — What happened: `viewed`, `clicked`, `submitted`, `started`, `completed`, `failed`

```
page_viewed
button_clicked
form_submitted
checkout_started
checkout_completed
payment_failed
search_performed
subscription_cancelled
```

### Naming Rules

| Rule | Correct | Incorrect |
|------|---------|-----------|
| Use `snake_case` | `cart_item_added` | `cartItemAdded`, `Cart Item Added` |
| Past tense verbs | `form_submitted` | `form_submit`, `form_submitting` |
| No abbreviations | `subscription_cancelled` | `sub_cncl` |
| No platform prefixes | `page_viewed` | `ios_page_viewed`, `web_page_viewed` |
| Specific objects over generic | `checkout_started` | `flow_started` |
| No redundant words | `search_performed` | `user_search_performed_event` |
| Max 3 segments | `cart_item_added` | `shopping_cart_item_quantity_added` |

### Reserved Prefixes

Some analytics platforms reserve or specially handle certain prefixes:

| Prefix | Platform | Usage |
|--------|----------|-------|
| `app_` | GA4 | Auto-collected events |
| `firebase_` | Firebase | System events |
| `$` | Amplitude | Default properties |
| `mp_` | Mixpanel | Internal properties |

Avoid these prefixes in custom event names to prevent collisions.

### Object Hierarchy

For complex features, use a two-level object hierarchy:

```
# Format: context_object_action (only when context is necessary for disambiguation)
settings_password_changed      # vs. onboarding_password_created
checkout_address_updated       # vs. profile_address_updated
```

Use the two-level form only when the same object_action exists in multiple contexts. Default to the simpler `object_action`.

### Noun-Verb Quick Reference

**Common objects (nouns):**

| Object | When to Use | Examples |
|--------|------------|---------|
| `page` / `screen` | Navigation events | `page_viewed`, `screen_viewed` |
| `button` | Click tracking on CTAs | `button_clicked` |
| `form` | Form lifecycle | `form_started`, `form_submitted` |
| `checkout` | Purchase flow | `checkout_started`, `checkout_completed` |
| `search` | Search interactions | `search_performed`, `search_result_clicked` |
| `feature` | Feature adoption | `feature_discovered`, `feature_used` |
| `subscription` | Billing lifecycle | `subscription_started`, `subscription_cancelled` |

**Common actions (verbs, past tense):**

| Action | When to Use | Pairs With |
|--------|------------|-----------|
| `viewed` | User sees content | `page`, `screen`, `product`, `article` |
| `clicked` | User taps/clicks | `button`, `link`, `tab` |
| `started` | Beginning of a flow | `checkout`, `onboarding`, `form` |
| `completed` | End of a flow (success) | `checkout`, `onboarding`, `form` |
| `failed` | End of a flow (error) | `payment`, `login`, `api_request` |
| `submitted` | User submits data | `form`, `review`, `feedback` |
| `selected` | User chooses from options | `payment_method`, `plan`, `filter` |

</instrumentation_layer>

---

<instrumentation_layer>

## Event Categories

### Page/Screen Views

Track when a user navigates to a distinct screen or page.

| Event Name | Trigger | Standard Properties |
|------------|---------|-------------------|
| `page_viewed` | Web page loads | `page_name`, `page_path`, `referrer`, `title` |
| `screen_viewed` | Mobile screen appears | `screen_name`, `screen_class`, `previous_screen` |

**Rules:**
- Fire once per navigation, not on re-renders
- Include referrer/previous screen for flow analysis
- Use the route name or screen identifier, not the full URL

### User Actions

Track intentional user interactions.

| Sub-category | Examples | When to track |
|--------------|----------|---------------|
| **Clicks** | `button_clicked`, `link_clicked` | Primary CTAs and navigation; skip decorative elements |
| **Form interactions** | `form_started`, `form_submitted`, `form_field_completed` | Track start, submit, and per-field completion for funnels |
| **Selections** | `filter_applied`, `option_selected`, `tab_switched` | User makes a choice that changes visible content |
| **Content** | `content_scrolled`, `video_played`, `file_downloaded` | User engages with content |
| **Social** | `content_shared`, `item_favorited`, `review_submitted` | User-generated interactions |

**Rules:**
- Track actions that inform product decisions, not every DOM event
- Include enough context to answer "what did the user choose?" without a separate lookup
- For high-frequency actions (scroll, hover), debounce or sample

### System Events

Track events generated by the application, not directly by user action.

| Sub-category | Examples | When to track |
|--------------|----------|---------------|
| **Errors** | `error_occurred`, `api_request_failed` | Unrecoverable errors and error states shown to user |
| **Performance** | `page_load_completed`, `api_latency_recorded` | Page loads, API response times, rendering milestones |
| **State changes** | `notification_received`, `sync_completed` | Background processes that affect user experience |

**Rules:**
- Include error codes and messages for debugging
- Sample high-frequency system events (e.g., every 10th API call) to control volume
- Distinguish user-facing errors from silent retries

### Lifecycle Events

Track feature-level milestones in a user journey.

| Event Name | Trigger | Purpose |
|------------|---------|---------|
| `onboarding_started` | User enters onboarding | Funnel entry |
| `onboarding_step_completed` | User completes a step | Funnel progress |
| `onboarding_completed` | User finishes onboarding | Funnel exit (success) |
| `onboarding_abandoned` | User leaves without completing | Funnel exit (drop-off) |

**Rules:**
- Every lifecycle must have `_started` and `_completed` events for funnel measurement
- Include a step/stage identifier for multi-step flows
- Track abandonment explicitly when detectable (unmount, navigation away)

</instrumentation_layer>

---

<instrumentation_layer>

## Property Schemas

### Standard Properties (present on every event)

These properties are typically set globally by the analytics SDK and do not need to be specified per-event:

| Property | Type | Description |
|----------|------|-------------|
| `event_id` | string (UUID) | Unique event identifier |
| `timestamp` | string (ISO 8601) | Event timestamp |
| `user_id` | string | Authenticated user identifier (null if anonymous) |
| `anonymous_id` | string | Device/session identifier |
| `session_id` | string | Current session identifier |
| `platform` | enum | `web`, `ios`, `android` |
| `app_version` | string | Application version |

### Event-Specific Properties

Define per-event using this schema:

```markdown
| Property | Type | Required | Description | Example |
|----------|------|----------|-------------|---------|
| `cart_value` | number | yes | Total cart value in base currency | `49.99` |
| `item_count` | integer | yes | Number of items in cart | `3` |
| `currency` | string (ISO 4217) | yes | Currency code | `"USD"` |
| `coupon_code` | string | no | Applied coupon, if any | `"SAVE20"` |
```

### Property Naming Rules

| Rule | Correct | Incorrect |
|------|---------|-----------|
| `snake_case` | `item_count` | `itemCount`, `ItemCount` |
| Descriptive names | `search_query` | `q`, `query` |
| No type suffixes | `created_at` | `created_at_timestamp` |
| Boolean as `is_`/`has_` | `is_premium`, `has_coupon` | `premium`, `coupon_applied` |
| IDs end in `_id` | `product_id` | `product`, `productID` |
| Counts end in `_count` | `item_count` | `items`, `num_items` |
| Timestamps end in `_at` | `created_at` | `creation_time` |

### Common Property Patterns

**Monetary values:**
```json
{ "amount": 49.99, "currency": "USD" }
```
Always pair amount with currency. Use the lowest denomination if handling integers (cents for USD).

**Identifiers:**
```json
{ "product_id": "prod_abc123", "category_id": "cat_456" }
```
Use the same identifier format as your backend. Prefer stable IDs over display names.

**Enumerations:**
```json
{ "payment_method": "credit_card" }
```
Define allowed values in the event schema. Use `snake_case` for enum values.

**Timestamps:**
```json
{ "created_at": "2026-03-11T14:30:00Z" }
```
ISO 8601 format, UTC timezone.

</instrumentation_layer>

---

## Event Versioning

### Why Version Events

Event schemas evolve: properties are added, renamed, or removed. Versioning ensures downstream consumers (dashboards, models, pipelines) can handle schema changes gracefully.

### Versioning Strategy

Assign a schema version to each event definition:

```markdown
| Event | Schema Version | Last Updated | Changes |
|-------|---------------|--------------|---------|
| `checkout_started` | 1.0 | 2026-03-11 | Initial definition |
| `checkout_started` | 1.1 | 2026-04-15 | Added `coupon_code` (optional) |
| `checkout_started` | 2.0 | 2026-07-01 | Renamed `total` to `cart_value` (breaking) |
```

### Version Bumping Rules

| Change type | Version bump | Example |
|-------------|-------------|---------|
| Add optional property | Patch (1.0 -> 1.1) | Add `coupon_code` |
| Add required property | Major (1.0 -> 2.0) | Add `currency` as required |
| Rename property | Major (1.0 -> 2.0) | `total` -> `cart_value` |
| Remove property | Major (1.0 -> 2.0) | Remove `legacy_id` |
| Change property type | Major (1.0 -> 2.0) | `price: string` -> `price: number` |
| Change enum values | Minor (1.0 -> 1.1) | Add new enum option |

### Including Version in Events

Include the schema version in the event payload or metadata:

```json
{
  "event": "checkout_started",
  "schema_version": "1.1",
  "properties": { "cart_value": 49.99 }
}
```

---

## Data Types

### Supported Types

| Type | Description | Example | Notes |
|------|-------------|---------|-------|
| `string` | Text value | `"checkout"` | UTF-8, max 1024 chars recommended |
| `number` | Float or decimal | `49.99` | Use for monetary values, measurements |
| `integer` | Whole number | `3` | Use for counts, indices |
| `boolean` | True/false | `true` | Use `is_`/`has_` naming |
| `enum` | Constrained string | `"credit_card"` | Document allowed values |
| `string (ISO 8601)` | Timestamp | `"2026-03-11T14:30:00Z"` | Always UTC |
| `string (ISO 4217)` | Currency code | `"USD"` | 3-letter currency code |
| `string (UUID)` | Unique identifier | `"a1b2c3d4-..."` | UUID v4 format |
| `array<string>` | String array | `["tag1", "tag2"]` | Use sparingly — complex types complicate querying |
| `object` | Nested object | `{ "address": {...} }` | Avoid nesting — flatten into top-level properties when possible |

### Type Validation

For each property, define validation constraints:

```markdown
| Property | Type | Validation |
|----------|------|------------|
| `cart_value` | number | >= 0, max 2 decimal places |
| `currency` | string (ISO 4217) | Must be valid ISO 4217 code |
| `item_count` | integer | >= 1, <= 999 |
| `payment_method` | enum | One of: `credit_card`, `debit_card`, `paypal`, `apple_pay`, `google_pay` |
```

---

## Taxonomy Governance

### Ownership

| Role | Responsibility |
|------|---------------|
| **Product Manager** | Approves new events, defines KPI requirements |
| **Data/Analytics Engineer** | Reviews schemas, ensures pipeline compatibility |
| **Feature Developer** | Proposes events during implementation, follows naming convention |
| **QA** | Validates events fire correctly with expected payloads |

### Event Lifecycle

```
PROPOSED → REVIEWED → APPROVED → IMPLEMENTED → VALIDATED → ACTIVE → DEPRECATED → REMOVED
```

| Stage | Who | Action |
|-------|-----|--------|
| Proposed | Developer / PM | Event defined in instrumentation spec |
| Reviewed | Data Engineer | Schema reviewed for consistency, naming, types |
| Approved | PM + Data | Event approved for implementation |
| Implemented | Developer | Tracking code added |
| Validated | QA | Event verified firing correctly |
| Active | All | Event in production, feeding dashboards |
| Deprecated | Data Engineer | Marked for removal, consumers notified |
| Removed | Developer | Tracking code removed |

### Deprecation Rules

- Mark deprecated events with a `_deprecated` suffix in documentation (not in the event name itself)
- Maintain deprecated events for at least 2 release cycles before removal
- Notify all dashboard/pipeline owners before deprecation
- Never reuse a deprecated event name for a different purpose

### Review Checklist for New Events

Before approving a new event:

- [ ] Name follows `object_action` convention
- [ ] Event is not a duplicate of an existing event
- [ ] All required properties are defined with types
- [ ] At least one KPI is linked
- [ ] Trigger condition is unambiguous
- [ ] No PII in default properties (email, name, phone only via opt-in)
- [ ] Privacy assessment completed (consent category, data retention)
- [ ] Schema version assigned

---

## Common Event Patterns

### Web Applications

#### Authentication Flow
```
session_started
login_form_viewed
login_attempted
login_succeeded
login_failed              → properties: { error_code, error_message }
password_reset_requested
password_reset_completed
logout_completed
```

#### E-commerce Flow
```
product_viewed            → properties: { product_id, category, price }
product_added_to_cart     → properties: { product_id, quantity, cart_value }
product_removed_from_cart → properties: { product_id, quantity, cart_value }
cart_viewed               → properties: { cart_value, item_count }
checkout_started          → properties: { cart_value, item_count }
checkout_step_completed   → properties: { step_number, step_name }
payment_method_selected   → properties: { payment_method }
order_completed           → properties: { order_id, total, currency, item_count }
```

#### Search & Discovery
```
search_performed          → properties: { query, results_count, filters_applied }
search_result_clicked     → properties: { query, result_position, result_id }
filter_applied            → properties: { filter_name, filter_value }
sort_changed              → properties: { sort_field, sort_direction }
```

#### Content Engagement
```
article_viewed            → properties: { article_id, category, word_count }
content_scrolled          → properties: { percent_scrolled, content_id }
video_played              → properties: { video_id, duration }
video_completed           → properties: { video_id, watch_time, percent_watched }
```

### Mobile Applications

#### App Lifecycle
```
app_opened                → properties: { source: "direct" | "push" | "deeplink" }
app_backgrounded          → properties: { session_duration }
app_updated               → properties: { previous_version, new_version }
push_notification_received → properties: { campaign_id, notification_type }
push_notification_opened  → properties: { campaign_id, notification_type }
```

#### Mobile-Specific Interactions
```
gesture_performed         → properties: { gesture_type: "swipe" | "pinch" | "long_press", target }
permission_requested      → properties: { permission_type: "camera" | "location" | "notifications" }
permission_granted        → properties: { permission_type }
permission_denied         → properties: { permission_type }
```

### SaaS / B2B Patterns

#### Feature Adoption
```
feature_discovered        → properties: { feature_name, discovery_source }
feature_activated         → properties: { feature_name, time_to_activate }
feature_used              → properties: { feature_name, usage_count }
feature_limit_reached     → properties: { feature_name, limit_type, current_usage }
```

#### Collaboration
```
workspace_created         → properties: { workspace_id, plan }
member_invited            → properties: { workspace_id, role, invite_method }
member_joined             → properties: { workspace_id, role, invite_source }
item_shared               → properties: { item_type, share_method, recipient_count }
```

---

<instrumentation_layer>

## Privacy-Compliant Tracking

### PII Assessment

For every event, classify its properties:

| PII Category | Examples | Default Policy |
|-------------|----------|---------------|
| **Direct identifiers** | email, full name, phone number, SSN | Never include in event properties. If needed, hash (SHA-256) and document. |
| **Indirect identifiers** | IP address, device fingerprint, precise geolocation | Anonymize or truncate. IP: truncate last octet. Geo: city-level only. |
| **Pseudonymous identifiers** | user_id, anonymous_id, session_id | Acceptable. Ensure deletion capability for GDPR/CCPA compliance. |
| **Behavioral data** | pages viewed, features used, purchase history | Generally acceptable. Document data retention period. |
| **Sensitive categories** | health data, financial details, political views | Require explicit consent and separate data handling. Avoid unless essential. |

### Consent Management Integration

Events must respect user consent preferences:

```typescript
// Before tracking, check consent state
function trackEvent(name: string, properties: Record<string, unknown>) {
  const consent = getConsentState();

  // Essential analytics: always allowed (functional necessity)
  if (isEssentialEvent(name)) {
    analytics.track(name, properties);
    return;
  }

  // Marketing/analytics: requires consent
  if (consent.analytics) {
    analytics.track(name, properties);
  }

  // Third-party: requires explicit opt-in
  if (consent.thirdParty) {
    thirdPartyAnalytics.track(name, properties);
  }
}
```

### Consent Categories

| Category | Description | Events Included |
|----------|------------|-----------------|
| **Essential** | Required for product functionality | Error tracking, authentication events, critical system events |
| **Analytics** | Product improvement and optimization | Feature usage, funnel events, engagement metrics |
| **Marketing** | Campaign attribution and targeting | UTM tracking, ad interaction events, referral tracking |
| **Third-party** | Data shared with external services | Events routed to third-party analytics (GA4, Facebook Pixel) |

### Data Retention Policies

Specify retention per event category in the instrumentation spec:

| Event Category | Retention Period | Rationale |
|---------------|-----------------|-----------|
| Revenue/transaction events | 7 years | Tax and financial compliance |
| Product analytics events | 13 months | GDPR standard retention for analytics |
| Marketing attribution events | 6 months | Campaign performance window |
| System/error events | 90 days | Debugging and monitoring |
| Session replay data | 30 days | UX research |

### Right-to-Deletion Support

Ensure the event architecture supports user data deletion requests:

- All events must include `user_id` (or `anonymous_id`) to enable per-user purging
- Document which data stores contain user events (analytics DB, data warehouse, third-party tools)
- Establish a deletion SLA (e.g., 30 days from request to complete purge)
- Test deletion workflow before launch

</instrumentation_layer>
