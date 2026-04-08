# Tracking Implementation Reference

Implementation patterns, SDK guidance, data layer design, and QA checklists for analytics instrumentation.

## Table of Contents

1. [Analytics SDK Patterns](#analytics-sdk-patterns)
2. [SDK Comparison and Selection](#sdk-comparison-and-selection)
3. [Data Layer Design](#data-layer-design)
4. [Server-Side vs. Client-Side Tracking](#server-side-vs-client-side-tracking)
5. [Event Validation](#event-validation)
6. [QA Checklist for Instrumentation](#qa-checklist-for-instrumentation)
7. [Per-Component Tracking Spec Format](#per-component-tracking-spec-format)

---

<instrumentation_layer>

## Analytics SDK Patterns

### Segment

Segment is a customer data platform that routes events to multiple destinations.

#### Track Call

```javascript
// Standard track call
analytics.track('checkout_started', {
  cart_value: 49.99,
  item_count: 3,
  currency: 'USD'
});

// With context overrides
analytics.track('checkout_started', {
  cart_value: 49.99
}, {
  context: { groupId: 'workspace_abc123' }
});
```

#### Identify Call

```javascript
// Set user identity (call on login/signup)
analytics.identify('user_123', {
  email: 'user@example.com',
  plan: 'premium',
  created_at: '2026-01-15T10:00:00Z'
});
```

#### Page/Screen Call

```javascript
// Web page view
analytics.page('Checkout', {
  path: '/checkout',
  referrer: '/cart'
});

// Mobile screen view
analytics.screen('Checkout', {
  previous_screen: 'Cart'
});
```

#### Group Call (B2B)

```javascript
// Associate user with a workspace/organization
analytics.group('workspace_abc123', {
  name: 'Acme Corp',
  plan: 'enterprise',
  member_count: 25
});
```

#### Implementation Notes

- Initialize once in the app entry point
- Use middleware for global property enrichment
- Segment's `anonymousId` handles pre-authentication tracking automatically
- Use `integrations` object to control which destinations receive specific events

</instrumentation_layer>

---

<instrumentation_layer>

### Amplitude

#### Track Event

```javascript
// Standard event
amplitude.track('checkout_started', {
  cart_value: 49.99,
  item_count: 3,
  currency: 'USD'
});

// With event options
amplitude.track({
  event_type: 'checkout_started',
  event_properties: {
    cart_value: 49.99,
    item_count: 3
  },
  user_properties: {
    plan: 'premium'
  }
});
```

#### Identify

```javascript
// Set user properties
const identifyEvent = new amplitude.Identify();
identifyEvent.set('plan', 'premium');
identifyEvent.set('signup_date', '2026-01-15');
amplitude.identify(identifyEvent);
```

#### Revenue Tracking

```javascript
// Dedicated revenue tracking
const revenue = new amplitude.Revenue()
  .setProductId('prod_abc123')
  .setQuantity(1)
  .setPrice(49.99);
amplitude.revenue(revenue);
```

#### Implementation Notes

- Amplitude auto-tracks page views and sessions in the browser SDK
- Use `setUserId` after authentication; SDK handles anonymous-to-known user merge
- Event properties are per-event; user properties persist across events
- Use `setGroup` for B2B account-level analytics

</instrumentation_layer>

---

<instrumentation_layer>

### Mixpanel

#### Track Event

```javascript
// Standard event
mixpanel.track('checkout_started', {
  cart_value: 49.99,
  item_count: 3,
  currency: 'USD'
});
```

#### Identify and Profile

```javascript
// Identify user
mixpanel.identify('user_123');

// Set persistent user properties (super properties)
mixpanel.people.set({
  $email: 'user@example.com',
  plan: 'premium'
});

// Set properties sent with every event
mixpanel.register({
  app_version: '2.1.0',
  platform: 'web'
});
```

#### Implementation Notes

- Use `mixpanel.register()` for properties that should accompany every event (super properties)
- Mixpanel's `$distinct_id` handles identity; call `mixpanel.identify()` on login
- Use `mixpanel.alias()` to link anonymous and authenticated IDs
- Time-based properties: use `mixpanel.time_event('checkout_started')` to auto-measure duration to `checkout_completed`

</instrumentation_layer>

---

<instrumentation_layer>

### Google Analytics 4 (GA4)

#### Track Event

```javascript
// Standard event via gtag
gtag('event', 'checkout_started', {
  cart_value: 49.99,
  item_count: 3,
  currency: 'USD'
});

// Enhanced e-commerce event
gtag('event', 'purchase', {
  transaction_id: 'order_abc123',
  value: 49.99,
  currency: 'USD',
  items: [{
    item_id: 'prod_abc123',
    item_name: 'Widget',
    price: 49.99,
    quantity: 1
  }]
});
```

#### Set User Properties

```javascript
gtag('set', 'user_properties', {
  plan: 'premium',
  account_type: 'business'
});
```

#### Implementation Notes

- GA4 has recommended event names (e.g., `purchase`, `sign_up`, `login`) — use them when they match your use case for automatic reporting
- Custom events use the same `gtag('event', ...)` pattern
- GA4 limits: 500 distinct event names, 25 parameters per event, 50 custom dimensions
- Use the GA4 DebugView for real-time event validation during development

</instrumentation_layer>

---

<instrumentation_layer>

### PostHog

#### Track Event

```javascript
// Standard event
posthog.capture('checkout_started', {
  cart_value: 49.99,
  item_count: 3,
  currency: 'USD'
});
```

#### Identify

```javascript
// Identify user
posthog.identify('user_123', {
  email: 'user@example.com',
  plan: 'premium'
});
```

#### Feature Flags Integration

```javascript
// Check feature flag (combines analytics + experimentation)
if (posthog.isFeatureEnabled('new_checkout_flow')) {
  // Show new flow
  posthog.capture('feature_flag_evaluated', {
    flag: 'new_checkout_flow',
    result: true
  });
}
```

#### Implementation Notes

- Self-hosted option available (privacy-first, EU data residency)
- Combines analytics + session replay + feature flags in one platform
- Auto-captures page views, clicks, and form submissions by default
- Use `posthog.group()` for B2B organization-level analytics

</instrumentation_layer>

---

<instrumentation_layer>

### SDK-Agnostic Wrapper Pattern

For projects using multiple analytics tools or anticipating SDK changes, implement a wrapper:

```typescript
// analytics.ts — thin wrapper over the active SDK
interface AnalyticsClient {
  track(event: string, properties?: Record<string, unknown>): void;
  identify(userId: string, traits?: Record<string, unknown>): void;
  page(name: string, properties?: Record<string, unknown>): void;
}

class Analytics implements AnalyticsClient {
  private providers: AnalyticsClient[];

  constructor(providers: AnalyticsClient[]) {
    this.providers = providers;
  }

  track(event: string, properties?: Record<string, unknown>): void {
    this.providers.forEach(p => p.track(event, properties));
  }

  identify(userId: string, traits?: Record<string, unknown>): void {
    this.providers.forEach(p => p.identify(userId, traits));
  }

  page(name: string, properties?: Record<string, unknown>): void {
    this.providers.forEach(p => p.page(name, properties));
  }
}
```

Recommend this pattern in the tracking spec when:
- The project uses more than one analytics provider
- There is a chance the primary provider will change
- The team wants to add analytics providers incrementally

</instrumentation_layer>

---

<instrumentation_layer>

## SDK Comparison and Selection

### Decision Matrix

| Criterion | Segment | Amplitude | Mixpanel | PostHog | GA4 |
|-----------|---------|-----------|----------|---------|-----|
| **Primary use case** | CDP / routing | Behavioral analytics | Product analytics | Self-hosted analytics | Web analytics |
| **Self-hosted option** | No | No | No | Yes | No |
| **EU data residency** | Yes (add-on) | Yes (add-on) | Yes (EU DC) | Yes (self-host) | Limited |
| **Feature flags** | No | Yes (Experiment) | No | Yes (built-in) | No |
| **Session replay** | No | Yes (add-on) | No | Yes (built-in) | No |
| **Multi-destination** | Yes (300+) | Limited | No | Limited | GTM |
| **Free tier** | 1K MTU | 100K events | 100K events | 1M events (self) | Unlimited |
| **Best for** | Multi-tool stack | Scale analytics | Quick setup | Privacy-first | Google ecosystem |

### When to Use Each

| Scenario | Recommendation |
|----------|---------------|
| Need to send data to multiple analytics tools | **Segment** — acts as a router to 300+ destinations |
| Primary need is product analytics with cohorts/funnels | **Amplitude** or **Mixpanel** — strong built-in analysis |
| Privacy is a top concern, want to own your data | **PostHog** — self-host on your own infrastructure |
| Already in the Google ecosystem, need web analytics | **GA4** — free, integrates with Google Ads and BigQuery |
| Early stage, want analytics + feature flags + session replay | **PostHog** — all-in-one with generous free tier |
| Enterprise with existing data warehouse | **Segment** + warehouse connector, then analyze in your BI tool |

</instrumentation_layer>

---

## Data Layer Design

### What Is a Data Layer

A data layer is a structured JavaScript object (or equivalent) that centralizes data needed for analytics, decoupling business logic from tracking implementation.

### When to Use a Data Layer

| Scenario | Data Layer? | Why |
|----------|-------------|-----|
| Single-page app with one analytics SDK | Optional | SDK calls in components may suffice |
| Multiple analytics tools (GA4 + Segment + Amplitude) | Recommended | Prevents duplicate logic per provider |
| Tag manager (GTM) in use | Required | GTM reads from the data layer |
| Server-rendered pages with client-side tracking | Recommended | Server populates data layer, client reads it |
| Complex e-commerce with many product interactions | Recommended | Centralizes product/cart data |

### Data Layer Structure

```javascript
// Initialize on page load
window.dataLayer = window.dataLayer || [];

// Push events and context
window.dataLayer.push({
  event: 'checkout_started',
  ecommerce: {
    cart_value: 49.99,
    item_count: 3,
    currency: 'USD',
    items: [
      { product_id: 'prod_abc', name: 'Widget', price: 49.99, quantity: 1 }
    ]
  },
  user: {
    user_id: 'user_123',
    plan: 'premium',
    is_authenticated: true
  }
});
```

### Data Layer Rules

| Rule | Description |
|------|-------------|
| **Immutable pushes** | Always push new objects; never mutate existing entries |
| **Event-driven** | Every push should include an `event` key that triggers tag firing |
| **Flat when possible** | Prefer `cart_value` over `ecommerce.cart.total` for simpler GTM variable mapping |
| **No PII by default** | Never push email, phone, or name without explicit consent and hashing |
| **Clear on navigation** | Reset transient data (e.g., ecommerce context) on page transitions in SPAs |

### Data Layer Spec Format

Include this in the tracking spec when a data layer is needed:

```markdown
### Data Layer Specification

**Structure:**
| Key | Type | Source | Cleared On |
|-----|------|--------|------------|
| `event` | string | Component pushes | Each push |
| `ecommerce.cart_value` | number | Cart store | Route change |
| `user.user_id` | string | Auth state | Logout |
| `user.plan` | string | User profile | Profile update |

**Push Points:**
| Component | Event Pushed | Trigger |
|-----------|-------------|---------|
| CartPage | `cart_viewed` | Component mount |
| CheckoutForm | `checkout_started` | Form render |
| PaymentSuccess | `order_completed` | Success response |
```

---

<instrumentation_layer>

## Server-Side vs. Client-Side Tracking

### Comparison

| Dimension | Client-Side | Server-Side |
|-----------|-------------|-------------|
| **Fires when** | User interacts in the browser/app | Backend processes an action |
| **Blocked by** | Ad blockers, privacy extensions | Nothing — runs on your server |
| **Latency** | Immediate (user action -> event) | Slight delay (action -> server -> event) |
| **Reliability** | Lower (network issues, page unload) | Higher (server controls delivery) |
| **Data access** | Frontend state only | Full backend context (user record, transaction details) |
| **PII handling** | Risk of exposing PII in browser | PII stays server-side, only hashed IDs sent to analytics |
| **Cost** | Free (browser sends events) | Server compute cost per event |

### When to Use Each

| Use Case | Recommendation | Why |
|----------|---------------|-----|
| Button clicks, form interactions | Client-side | Only the client knows about UI interactions |
| Page/screen views | Client-side | Navigation is a client event |
| Revenue/transaction events | Server-side | Prevents manipulation, includes full order details |
| Account changes (plan upgrade, cancellation) | Server-side | Backend is the source of truth |
| Events that must not be missed | Server-side | Ad blockers cannot interfere |
| A/B test exposure | Server-side | Assignment happens server-side |
| Funnels combining UI + backend | Both | Client tracks steps, server tracks outcomes |

### Hybrid Approach

For critical flows, track on both sides and deduplicate:

```markdown
| Event | Client-Side | Server-Side | Dedup Strategy |
|-------|-------------|-------------|----------------|
| `checkout_started` | Yes | No | — |
| `checkout_step_completed` | Yes | No | — |
| `order_completed` | No | Yes | — |
| `payment_processed` | Yes (optimistic) | Yes (authoritative) | Server event takes precedence; discard client if server arrives within 5s |
```

### Implementation Notes for Server-Side

- Use the analytics SDK's server library (e.g., `analytics-node` for Segment, Amplitude HTTP API)
- Include `user_id` and `timestamp` on every server-side event
- Batch events to reduce HTTP overhead (most SDKs batch automatically)
- Set up a dead-letter queue for failed event deliveries

</instrumentation_layer>

---

## Event Validation

### Schema Validation

Define a validation schema for each event. Use this at development time (compile/lint) and at runtime (before sending):

```typescript
// Example: Zod schema for event validation
import { z } from 'zod';

const CheckoutStartedSchema = z.object({
  cart_value: z.number().min(0),
  item_count: z.number().int().min(1),
  currency: z.string().length(3),  // ISO 4217
  coupon_code: z.string().optional()
});

// Validate before sending
function trackEvent(name: string, properties: unknown, schema: z.ZodSchema) {
  const result = schema.safeParse(properties);
  if (!result.success) {
    console.error(`Invalid event "${name}":`, result.error.issues);
    return; // or send to error tracking, or send with validation_error flag
  }
  analytics.track(name, result.data);
}
```

### Validation Rules by Property Type

| Type | Validation | Example |
|------|-----------|---------|
| `string` | Non-empty, max length | `z.string().min(1).max(1024)` |
| `number` | Range, precision | `z.number().min(0).multipleOf(0.01)` |
| `integer` | Whole number, range | `z.number().int().min(1).max(999)` |
| `boolean` | Strict boolean | `z.boolean()` |
| `enum` | Allowed values | `z.enum(['credit_card', 'paypal', 'apple_pay'])` |
| `ISO 8601` | Date format | `z.string().datetime()` |
| `ISO 4217` | Currency code | `z.string().length(3).regex(/^[A-Z]{3}$/)` |
| `UUID` | UUID format | `z.string().uuid()` |

### Runtime Validation Strategy

| Environment | Behavior on Invalid Event |
|-------------|--------------------------|
| Development | Throw error, block event, log to console |
| Staging | Log warning, send event with `_validation_error: true` property |
| Production | Log warning silently, send event (do not block user experience) |

### Common Validation Failures

| Failure | Cause | Prevention |
|---------|-------|-----------|
| Missing required property | Property not passed to track call | Schema validation at call site |
| Wrong type (string instead of number) | Template literal or concatenation | TypeScript types on event properties |
| Empty string for required field | Uninitialized state | Default values or early return |
| NaN for numeric property | Division by zero, parse failure | Guard clause before tracking |
| PII in properties | Accidental inclusion of email/name | Blocklist check in validation layer |

---

<instrumentation_layer>

## QA Checklist for Instrumentation

### Pre-Implementation

- [ ] Event taxonomy document reviewed and approved
- [ ] All event names follow `object_action` convention
- [ ] All events have defined triggers, properties, and types
- [ ] KPI-to-event mapping is complete with no gaps
- [ ] Data layer design documented (if applicable)
- [ ] Validation schemas defined for all events
- [ ] Privacy assessment completed for all events

### During Implementation

- [ ] Analytics SDK initialized correctly in app entry point
- [ ] User identification call fires on login/signup
- [ ] Page/screen view events fire on navigation (not on re-render)
- [ ] Each event fires at the correct trigger point (verified via debugger)
- [ ] Event payloads match the defined schema (check types, required fields)
- [ ] No duplicate events on the same user action (check for re-render issues)
- [ ] Events do not fire in test/development environments without explicit flag
- [ ] No PII in event properties (email, name, phone, IP address)
- [ ] Consent check is performed before non-essential event tracking

### Post-Implementation Verification

For each event in the taxonomy, verify:

```markdown
| Event | Trigger Action | Fires? | Payload Correct? | No Duplicates? | Cross-Platform? | Notes |
|-------|---------------|--------|-----------------|---------------|----------------|-------|
| `checkout_started` | Navigate to /checkout | [ ] | [ ] | [ ] | [ ] | |
| `payment_method_selected` | Select payment option | [ ] | [ ] | [ ] | [ ] | |
| `order_completed` | Submit order | [ ] | [ ] | [ ] | [ ] | |
```

### Verification Methods

| Method | Tool | When to Use |
|--------|------|-------------|
| **Network tab** | Browser DevTools | Verify events appear as HTTP requests to analytics endpoint |
| **Analytics debugger** | Segment Debugger, Amplitude Event Explorer, GA4 DebugView, PostHog Toolbar | Real-time event inspection with property details |
| **Console logging** | Custom `analytics.debug()` or SDK debug mode | Development-time verification |
| **Automated tests** | Jest/Vitest with mock analytics client | CI/CD validation that track calls fire with expected arguments |
| **Proxy inspection** | Charles Proxy, mitmproxy | Mobile app event verification |
| **Browser agent** | `agent-browser network requests --filter` | End-to-end verification of event firing across flows |

### Automated Test Pattern

```typescript
// Example: Jest test for analytics events
import { analytics } from './analytics';

jest.mock('./analytics');

describe('CheckoutPage', () => {
  it('fires checkout_started on mount', () => {
    render(<CheckoutPage />);

    expect(analytics.track).toHaveBeenCalledWith('checkout_started', {
      cart_value: expect.any(Number),
      item_count: expect.any(Number),
      currency: expect.stringMatching(/^[A-Z]{3}$/)
    });
  });

  it('fires checkout_started exactly once', () => {
    render(<CheckoutPage />);

    expect(analytics.track).toHaveBeenCalledTimes(1);
  });
});
```

### Common QA Issues

| Issue | Symptom | Fix |
|-------|---------|-----|
| Double-firing | Event count 2x expected | Check for re-renders, missing cleanup in useEffect |
| Missing on fast navigation | Event not captured on quick page changes | Use `beforeunload` or `sendBeacon` for critical events |
| Wrong property value | `cart_value: "49.99"` (string not number) | Add type coercion or schema validation |
| Event fires in tests | Analytics calls in unit test output | Mock analytics module in test setup |
| Ad blocker drops events | Events missing in production for subset of users | Proxy analytics through first-party domain or use server-side |
| Consent not checked | Events fire for users who declined analytics consent | Add consent gate in tracking wrapper |

</instrumentation_layer>

---

## Per-Component Tracking Spec Format

Use this format in Phase 5 (Tracking Spec) of the `bi-instrumentation` workflow. Each screen or component gets a dedicated section that a developer can implement from without referencing other documents.

### Template

```markdown
## Screen: <Screen Name>

**Route:** `<URL path or screen identifier>`
**Component:** `<React/Vue/Swift component name>`

### Events

#### `<event_name>`

| Field | Value |
|-------|-------|
| **Trigger** | <exact user action or system condition> |
| **Timing** | <on click / on mount / on unmount / debounced N ms / on success response> |
| **Tracking** | <client-side / server-side / hybrid> |
| **SDK Call** | `analytics.track('<event_name>', { <properties> })` |
| **Payload** | See below |
| **Validation** | <property constraints> |
| **KPI** | <which KPI this feeds> |
| **Consent** | <essential / analytics / marketing> |

**Payload:**
```json
{
  "property_1": "<type> — <description>",
  "property_2": "<type> — <description>"
}
```

**Implementation Notes:**
- <Where in the component code to add the call>
- <Any state or props needed for properties>
- <Edge cases: empty state, error state, loading state>

---

#### `<next_event_name>`
<!-- Repeat for each event on this screen -->

### QA Steps

- [ ] <step to trigger event 1> — verify payload in debugger
- [ ] <step to trigger event 2> — verify payload in debugger
- [ ] Verify no events fire on page re-render without user action
- [ ] Verify events fire correctly after page refresh
- [ ] Verify events work with ad blocker enabled (if using server-side fallback)
- [ ] Verify consent gate prevents tracking when analytics consent is denied
```

### Filled Example

```markdown
## Screen: Checkout Page

**Route:** `/checkout`
**Component:** `CheckoutPage.tsx`

### Events

#### `checkout_started`

| Field | Value |
|-------|-------|
| **Trigger** | User lands on checkout page |
| **Timing** | On component mount (useEffect, empty deps) |
| **Tracking** | Client-side |
| **SDK Call** | `analytics.track('checkout_started', { cart_value, item_count, currency })` |
| **Validation** | `cart_value` > 0, `currency` is 3-letter ISO code, `item_count` >= 1 |
| **KPI** | Checkout Conversion Rate (denominator) |
| **Consent** | Analytics |

**Payload:**
```json
{
  "cart_value": 49.99,
  "item_count": 3,
  "currency": "USD"
}
```

**Implementation Notes:**
- Add in `useEffect(() => { ... }, [])` to fire once on mount
- Read `cart_value` and `item_count` from cart store/context
- Do not fire if cart is empty (guard: `if (items.length === 0) return`)

---

#### `payment_method_selected`

| Field | Value |
|-------|-------|
| **Trigger** | User selects a payment method |
| **Timing** | On selection change handler |
| **Tracking** | Client-side |
| **SDK Call** | `analytics.track('payment_method_selected', { payment_method })` |
| **Validation** | `payment_method` is one of: `credit_card`, `debit_card`, `paypal`, `apple_pay`, `google_pay` |
| **KPI** | Payment Method Distribution |
| **Consent** | Analytics |

**Payload:**
```json
{
  "payment_method": "credit_card"
}
```

**Implementation Notes:**
- Add in the `onChange` handler of the payment method selector
- Only fire on actual selection change (not on re-render)
- If the user changes their selection, fire again with the new value

---

#### `order_completed`

| Field | Value |
|-------|-------|
| **Trigger** | Order confirmation received from server |
| **Timing** | On success response from POST /api/orders |
| **Tracking** | Server-side (primary), Client-side (optimistic) |
| **SDK Call** | `analytics.track('order_completed', { order_id, total, currency, item_count, payment_method })` |
| **Validation** | `order_id` is non-empty string, `total` > 0, `item_count` >= 1 |
| **KPI** | Checkout Conversion Rate (numerator), Revenue |
| **Consent** | Essential (revenue tracking) |

**Payload:**
```json
{
  "order_id": "order_abc123",
  "total": 49.99,
  "currency": "USD",
  "item_count": 3,
  "payment_method": "credit_card"
}
```

**Implementation Notes:**
- Fire in the `.then()` / success handler of the order submission API call
- Use the `order_id` from the server response, not a client-generated ID
- Consider server-side tracking as primary for this event (revenue integrity)
- If using server-side: client event serves as optimistic confirmation only

### QA Steps

- [ ] Navigate to /checkout with items in cart — verify `checkout_started` fires once
- [ ] Navigate to /checkout with empty cart — verify `checkout_started` does NOT fire
- [ ] Select "PayPal" — verify `payment_method_selected` fires with `payment_method: "paypal"`
- [ ] Change from PayPal to Credit Card — verify second `payment_method_selected` fires
- [ ] Complete order — verify `order_completed` fires with correct `order_id` from server
- [ ] Refresh checkout page — verify `checkout_started` fires again (new session intent)
- [ ] Verify no duplicate `order_completed` on double-click of submit button
- [ ] Deny analytics consent — verify `checkout_started` and `payment_method_selected` do NOT fire
- [ ] Deny analytics consent — verify `order_completed` still fires (essential event)
```

### Grouping Guidelines

| Feature Size | Grouping Strategy |
|-------------|-------------------|
| Small (1-3 screens) | One section per screen |
| Medium (4-10 screens) | Group by user journey (e.g., "Onboarding Flow", "Purchase Flow") |
| Large (10+ screens) | Group by feature area, with sub-sections per screen |

For multi-step flows, add a flow diagram at the top showing which events fire at each step:

```markdown
### Flow: Checkout

Cart Page -> [cart_viewed] -> Checkout Page -> [checkout_started] -> Payment -> [payment_method_selected] -> Confirm -> [order_completed]
                                                                                                    | (error)
                                                                                              [payment_failed]
```
