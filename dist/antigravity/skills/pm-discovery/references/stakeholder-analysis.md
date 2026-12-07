# Stakeholder Analysis & Constraint Frameworks

Reference material for Phase 4 of `pm-discovery`. These frameworks structure the autonomous analysis of stakeholders, constraints, risks, and dependencies. The goal is systematic identification --- ad-hoc analysis misses the stakeholders who later become blockers and the constraints that later blow up timelines.

<edge_cases>

### Stakeholder Analysis Edge Cases

| Scenario | How to Handle |
|----------|---------------|
| **No clear decision maker** | Flag as a risk in the brief. Recommend the AC identify an Accountable party before `pm-spec` begins. |
| **Stakeholder is both Responsible and Accountable** | Acceptable for small initiatives. For larger ones, recommend splitting so accountability is independent of execution. |
| **External stakeholder is unreachable** | Record their role and concerns as assumptions. Flag in the assumption map as "Unknown, High Risk." |
| **Conflicting stakeholder interests** | Document both positions. Do not resolve during discovery --- surface the conflict for the AC to address. |
| **Stakeholder identified after brief is approved** | Update the brief with the new stakeholder. Re-assess power/interest grid and RACI assignments. Notify the AC of the change. |

</edge_cases>

---

## RACI Matrix

RACI clarifies who does what, preventing both gaps (nobody owns it) and conflicts (three people think they own it). Every initiative needs clear role assignments before work begins.

### Role Definitions

| Role | Definition | Count per Decision |
|------|-----------|-------------------|
| **Responsible** | Does the work. Executes the task or deliverable. | One or more |
| **Accountable** | Owns the outcome. Has final decision authority. Signs off. | Exactly one |
| **Consulted** | Provides input before a decision. Two-way communication. | Zero or more |
| **Informed** | Notified after a decision. One-way communication. | Zero or more |

### Building the Matrix

1. **List decisions/deliverables** down the left column --- not tasks, but decision points and outputs (e.g., "Approve initiative brief," "Define success metrics," "Allocate budget")

2. **List stakeholders** across the top --- use roles, not names, so the matrix survives personnel changes

3. **Assign one letter per cell** --- if a cell needs two letters, the responsibility is not clear enough. Split the decision or clarify the role.

### Common RACI Mistakes

| Mistake | Symptom | Fix |
|---------|---------|-----|
| No "A" for a decision | Decisions stall or get relitigated | Every row must have exactly one A |
| Multiple "A"s | Accountability is diffused; finger-pointing when things go wrong | One A per decision. If two people must agree, make one A and the other C |
| Too many "C"s | Decisions take forever because too many people must weigh in | Be ruthless about who truly needs to be consulted vs. informed |
| "R" without capacity | The responsible person is overloaded | Check capacity before assigning. If overloaded, flag as a constraint |
| Missing stakeholders | Surprises late in the initiative | Use the identification checklist below |

### Stakeholder Identification Checklist

To avoid missing stakeholders, check each category:

- **Problem owners** --- Who experiences the problem directly?
- **Decision makers** --- Who can approve, fund, or kill this initiative?
- **Budget holders** --- Who controls the money?
- **Domain experts** --- Who has specialized knowledge needed for the solution?
- **Implementers** --- Who will build or execute?
- **Operators** --- Who will maintain or run the result after launch?
- **Affected parties** --- Who is impacted even though they did not ask for this?
- **Regulators/compliance** --- Who enforces rules that constrain the solution?
- **External partners** --- Vendors, customers, or partners who play a role?

---

## Power/Interest Grid

The power/interest grid determines how much attention each stakeholder requires. Treating all stakeholders equally wastes effort on low-influence parties and under-serves high-influence ones.

### The Grid

```
                    Interest in Initiative
                    Low              High
                +--------------+--------------+
   High         |   Keep       |   Manage     |
   Power/       |   Satisfied  |   Closely    |
   Influence    |              |              |
                +--------------+--------------+
   Low          |   Monitor    |   Keep       |
   Power/       |   (minimal   |   Informed   |
   Influence    |    effort)   |              |
                +--------------+--------------+
```

### Quadrant Strategies

| Quadrant | Strategy | Communication Frequency | Example |
|----------|----------|------------------------|---------|
| **Manage Closely** (high power, high interest) | Active engagement. Involve in decisions. Address concerns proactively. | Weekly or more | Executive sponsor, product lead |
| **Keep Satisfied** (high power, low interest) | Provide high-level updates. Do not overwhelm with detail. Surface issues early. | Bi-weekly summaries | CEO, board member |
| **Keep Informed** (low power, high interest) | Regular updates. Listen to concerns. Leverage their enthusiasm. | Weekly updates | End users, junior team members |
| **Monitor** (low power, low interest) | Minimal communication. Check in if their situation changes. | Monthly or as-needed | Tangentially affected teams |

### Assessing Power and Interest

**Power indicators:**
- Can approve or block budget
- Can assign or reassign resources
- Has organizational authority over affected teams
- Controls a critical dependency (technical system, vendor relationship)
- Has informal influence (respected opinion leader)

**Interest indicators:**
- Directly affected by the problem or solution
- Has expressed opinions or requests about this area
- Will need to change their workflow
- Has a KPI tied to the outcome
- Volunteered to participate

---

<constraint_taxonomy>

## Constraint Taxonomy

Constraints are not obstacles to complain about --- they are design parameters. Identifying constraints early means the initiative brief accounts for reality rather than assuming a blank slate.

### Technical Constraints

| Constraint Type | What to Assess | Example |
|----------------|---------------|---------|
| **Platform limitations** | What can the existing infrastructure support? | "Our hosting plan limits to 10K concurrent connections" |
| **Integration requirements** | What systems must this connect with? What are their API limitations? | "The CRM API has a 100-request/minute rate limit" |
| **Data availability** | What data exists? What is its quality? What is missing? | "Customer satisfaction data is only collected quarterly" |
| **Technical debt** | What existing code/architecture constraints affect this? | "The auth system is being migrated; changes are frozen until Q3" |
| **Performance requirements** | What speed, scale, or reliability is required? | "Must handle 10x current load during peak season" |

### Business Constraints

| Constraint Type | What to Assess | Example |
|----------------|---------------|---------|
| **Budget** | What funding is available? Is it approved or speculative? | "Approved $50K; additional requires board approval" |
| **Timeline** | Hard deadlines vs. aspirational targets | "Regulatory compliance required by March 1" |
| **Revenue impact** | Does this affect current revenue streams? | "Cannot disrupt the billing flow during Q4 close" |
| **Contractual** | Existing agreements that limit options | "Vendor contract locks us into their API until 2025" |
| **Regulatory** | Compliance requirements that constrain the solution | "GDPR requires data residency in EU" |

### Organizational Constraints

| Constraint Type | What to Assess | Example |
|----------------|---------------|---------|
| **Team capacity** | Who is available? What competing priorities exist? | "Backend team is fully allocated to Platform v2 until April" |
| **Skill gaps** | Does the team have the expertise needed? | "No one on the team has experience with real-time data pipelines" |
| **Change appetite** | How much change can the organization absorb? | "Three major process changes already underway" |
| **Decision speed** | How fast can approvals happen? | "Architecture review board meets monthly" |
| **Culture** | Organizational norms that affect adoption | "Engineering teams prefer RFC-driven decisions" |

### External Constraints

| Constraint Type | What to Assess | Example |
|----------------|---------------|---------|
| **Market timing** | Windows of opportunity or competitive pressure | "Competitor launching similar feature in Q2" |
| **Vendor dependencies** | Third-party timelines, reliability, roadmaps | "Payment provider deprecating V1 API in June" |
| **Customer expectations** | Commitments made to customers | "Enterprise client was promised this capability in the renewal" |
| **Seasonal patterns** | Business cycles that affect timing | "Cannot deploy during holiday shopping season" |

### Constraint Classification

For each constraint, classify by flexibility:

| Flexibility | Meaning | Action |
|-------------|---------|--------|
| **Fixed** | Cannot be changed. Must design around it. | Accept as a design parameter |
| **Negotiable** | Can be changed with effort or approval | Identify who can change it and the cost |
| **Assumed** | Believed to be a constraint but not verified | Validate before treating as fixed |

Flag "Assumed" constraints explicitly. Unverified assumptions that turn out to be wrong waste effort designing around phantom limitations.

</constraint_taxonomy>

---

<risk_framework>

## Risk Identification and Scoring

Risk identification is not about listing everything that could go wrong. It is about identifying the risks that could derail the initiative and having a plan before they materialize.

### Risk Categories

| Category | Focus Area | Example Risks |
|----------|-----------|---------------|
| **Execution** | Can we build it? | Technical complexity underestimated, key person leaves, scope creep |
| **Adoption** | Will people use it? | Users resist change, training insufficient, workarounds persist |
| **Market** | Does the context hold? | Competitor moves first, market conditions shift, regulation changes |
| **Resource** | Do we have what we need? | Budget cut, team reassigned, vendor raises prices |
| **Dependency** | Will others deliver? | Upstream initiative delayed, API not ready, partner misses deadline |

### Likelihood x Impact Matrix

Score each risk on two dimensions:

```
                    Impact on Initiative
                    Low         Medium       High
                +----------+----------+----------+
   High         |  Medium  |   High   | Critical |
   Likelihood   |          |          |          |
                +----------+----------+----------+
   Medium       |   Low    |  Medium  |   High   |
   Likelihood   |          |          |          |
                +----------+----------+----------+
   Low          |   Low    |   Low    |  Medium  |
   Likelihood   |          |          |          |
                +----------+----------+----------+
```

### Scoring Definitions

**Likelihood:**
| Level | Definition |
|-------|-----------|
| **High** | More likely than not to occur (>50%). Has happened before in similar initiatives. |
| **Medium** | Could go either way (20-50%). Plausible but not certain. |
| **Low** | Unlikely but possible (<20%). Would require unusual circumstances. |

**Impact:**
| Level | Definition |
|-------|-----------|
| **High** | Derails the initiative. Requires re-planning, significant budget/timeline change, or initiative cancellation. |
| **Medium** | Causes meaningful disruption. Requires scope adjustment or deadline extension but initiative continues. |
| **Low** | Minor inconvenience. Can be absorbed within existing plans. |

### Risk Response Strategies

For each identified risk, assign one of four response strategies:

| Strategy | When to Use | Example |
|----------|------------|---------|
| **Mitigate** | Reduce likelihood or impact through proactive action | "Cross-train a second engineer on the payment system" |
| **Avoid** | Change the plan to eliminate the risk entirely | "Use the stable V2 API instead of the beta V3 API" |
| **Transfer** | Shift the risk to a third party | "Use a managed service instead of self-hosting the database" |
| **Accept** | Acknowledge the risk and prepare a contingency | "If the vendor is late, we launch with manual fallback process" |

### Risk Register Format

| ID | Risk | Category | Likelihood | Impact | Score | Response Strategy | Owner | Trigger Indicator |
|----|------|----------|-----------|--------|-------|------------------|-------|-------------------|
| R1 | Key engineer leaves mid-initiative | Resource | Medium | High | High | Mitigate: document architecture decisions, pair program | Tech Lead | Engineer signals dissatisfaction |
| R2 | API rate limits block scaling | Technical | Low | High | Medium | Avoid: implement caching layer from the start | Backend team | Load tests show >80% rate limit usage |

**Trigger indicators** are observable signals that a risk is materializing. Define them upfront so the team can react early rather than after impact.

</risk_framework>

---

<dependency_framework>

## Dependency Mapping

Dependencies are the connective tissue between initiatives. Unmapped dependencies cause cascading delays and surprise blockers.

### Dependency Types

| Type | Direction | Example |
|------|----------|---------|
| **Upstream** | This initiative needs something from another initiative/team | "Needs the new auth API to be live before we can integrate" |
| **Downstream** | Another initiative/team needs something from this one | "The mobile app team is waiting for our API to start their work" |
| **Shared resource** | Multiple initiatives compete for the same resource | "Both initiatives need the data engineering team in Q2" |
| **External** | Depends on a third party outside the organization | "Vendor must deliver SDK update before integration is possible" |

### Mapping Process

1. **List all inputs** --- What does this initiative need that it does not control?
2. **List all outputs** --- What does this initiative produce that others are waiting for?
3. **Identify shared resources** --- What people, systems, or budgets are shared with other active work?
4. **Assess each dependency:**
   - **Status:** Confirmed / At risk / Unknown
   - **Expected date:** When is it needed? When is it expected?
   - **Buffer:** What happens if it is late? How much slack exists?
   - **Alternative:** Is there a fallback if the dependency fails?

### Dependency Visualization

For the initiative brief, present dependencies as a simple table:

| Dependency | Type | Owner | Needed By | Status | Fallback |
|-----------|------|-------|-----------|--------|----------|
| Auth API v2 | Upstream | Platform team | March 15 | On track | Use v1 with limitations |
| Data warehouse access | Upstream | Data team | February 1 | At risk | Manual CSV exports |
| API endpoints for mobile | Downstream | This initiative | April 1 | Not started | --- |

### Critical Path Dependencies

Highlight dependencies that are on the critical path --- if they slip, the initiative slips. These need:

- More frequent status checks
- Explicit escalation paths
- Defined fallback plans
- AC awareness (include in the brief's risk section)

</dependency_framework>
