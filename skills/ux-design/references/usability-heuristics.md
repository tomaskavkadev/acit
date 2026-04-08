# Usability Heuristics Reference

Nielsen's 10 usability heuristics with explanations, violation examples, and evaluation checklists.

## Severity Rating Scale

| Level | Label | Definition | Action |
|-------|-------|------------|--------|
| 0 | **Cosmetic** | Not a usability problem unless extra time is available | Fix if time permits |
| 1 | **Minor** | Users can easily work around the problem | Fix during implementation |
| 2 | **Major** | Significant user friction; important to fix | Fix before implementation |
| 3 | **Catastrophic** | Prevents task completion; users will fail or abandon | Must fix immediately |

When assigning severity, consider: frequency (how often does the user encounter this?), impact (how hard is it to overcome?), and persistence (is it a one-time issue or repeated?).

---

## H1: Visibility of System Status

The system should always keep users informed about what is going on, through appropriate feedback within reasonable time.

**What to check:**
- Does the user know what state the system is in at all times?
- Are loading states visible when actions take more than 1 second?
- Do progress indicators exist for multi-step processes?
- Is there immediate feedback for user actions (button clicks, form submissions)?
- Are success and failure states clearly communicated?

**Common violations:**
- No loading indicator during data fetch — user wonders if their click registered
- Form submission with no feedback — user clicks "Submit" and nothing visible happens
- No progress indicator on multi-step wizard — user does not know how many steps remain
- Background process completes silently — user never learns the result
- Stale data displayed without timestamp — user assumes data is current

**Checklist:**
- [ ] Every user action produces visible feedback within 100ms
- [ ] Operations > 1s show a loading indicator
- [ ] Operations > 10s show progress (percentage or steps)
- [ ] Current location in navigation is visually indicated
- [ ] System errors are surfaced to the user, not swallowed silently

---

## H2: Match Between System and the Real World

The system should speak the user's language, with words, phrases, and concepts familiar to the user, rather than system-oriented terms.

**What to check:**
- Are labels and messages written in user language, not developer language?
- Do icons and metaphors match real-world conventions?
- Is information presented in a natural and logical order?
- Do error messages explain the problem in human terms?

**Common violations:**
- Error message: "422 Unprocessable Entity" — should say "This email is already registered"
- Button labeled "Execute" instead of "Run Report"
- Date format inconsistent with user's locale
- Technical field names exposed (e.g., "user_id" instead of "Account Number")
- Sort order that makes sense to the database but not to the user

**Checklist:**
- [ ] No technical jargon, HTTP codes, or system terms visible to users
- [ ] Error messages describe the problem in plain language
- [ ] Icons and metaphors match user expectations
- [ ] Information is ordered by user priority, not data structure
- [ ] Terminology is consistent with the user's domain

---

## H3: User Control and Freedom

Users often choose system functions by mistake and need a clearly marked "emergency exit" to leave the unwanted state without having to go through an extended dialogue.

**What to check:**
- Can users undo actions?
- Can users cancel in-progress operations?
- Is there always a way to go back?
- Are destructive actions reversible or at least confirmed?

**Common violations:**
- No "Cancel" button on a multi-step form — user must complete or abandon (lose data)
- Destructive action (delete) with no undo or confirmation
- Modal with no close button or escape key support
- Wizard with no "Back" button
- Auto-save with no way to revert to previous version

**Checklist:**
- [ ] Every modal has a close mechanism (X button, Escape key, backdrop click)
- [ ] Multi-step flows have Back and Cancel options
- [ ] Destructive actions require confirmation or offer undo
- [ ] Users can exit any state without data loss
- [ ] Navigation allows returning to previous screens

---

## H4: Consistency and Standards

Users should not have to wonder whether different words, situations, or actions mean the same thing. Follow platform conventions.

**What to check:**
- Are the same actions labeled the same way across all screens?
- Do similar elements look and behave the same way?
- Does the design follow platform conventions (web, iOS, Android)?
- Are patterns reused rather than reinvented?

**Common violations:**
- "Save" on one screen, "Submit" on another, "Confirm" on a third — all do the same thing
- Primary action button is blue on one page, green on another
- Date picker uses different formats on different forms
- Navigation pattern changes between sections (sidebar vs. tabs vs. breadcrumbs)
- Link styling inconsistent — some links are underlined, others are not

**Checklist:**
- [ ] Same action = same label across all screens
- [ ] Same element type = same visual treatment
- [ ] Platform conventions are followed (e.g., link styling, button placement)
- [ ] Design patterns are reused, not reinvented per screen
- [ ] Terminology is consistent throughout the application

---

## H5: Error Prevention

Even better than good error messages is a careful design which prevents a problem from occurring in the first place.

**What to check:**
- Does the design prevent errors before they happen?
- Are constraints communicated before the user acts?
- Are dangerous actions guarded against accidental triggering?
- Do forms validate inline to catch mistakes early?

**Common violations:**
- Free-text input where a dropdown would prevent invalid entries
- Delete button adjacent to Edit button with no visual distinction
- Form allows submission with invalid data, then shows errors
- No character count on fields with length limits
- Date field allows impossible dates (Feb 30)

**Checklist:**
- [ ] Inline validation catches errors before submission
- [ ] Constraints are visible before the user acts (e.g., "Max 500 characters")
- [ ] Destructive actions are visually distinct from safe actions
- [ ] Dropdowns/selectors used where input values are constrained
- [ ] Confirmation step exists for irreversible actions

---

## H6: Recognition Rather Than Recall

Minimize the user's memory load by making objects, actions, and options visible. The user should not have to remember information from one part of the dialogue to another.

**What to check:**
- Is all necessary information visible on screen when the user needs it?
- Do users need to remember codes, IDs, or values from other screens?
- Are recently used items and frequent actions easily accessible?
- Are form fields pre-populated where possible?

**Common violations:**
- Settings page shows option codes without descriptions
- User must remember an item ID from one screen to enter it on another
- Search requires exact syntax with no autocomplete or suggestions
- Help text hidden behind a tooltip that requires hovering
- Related information split across tabs requiring the user to mentally stitch it together

**Checklist:**
- [ ] Labels are descriptive, not coded (no "Option A" without explanation)
- [ ] Context is visible where decisions are made
- [ ] Autocomplete and suggestions reduce recall burden
- [ ] Recently used items are accessible
- [ ] Related information is co-located, not split across views

---

## H7: Flexibility and Efficiency of Use

Accelerators — unseen by the novice user — may often speed up the interaction for the expert user such that the system can cater to both inexperienced and experienced users.

**What to check:**
- Can expert users perform tasks faster through shortcuts?
- Are there multiple paths to complete common tasks?
- Can the interface be customized or personalized?
- Are frequent actions easily accessible?

**Common violations:**
- No keyboard shortcuts for power users
- Only one path to perform a common action (e.g., must navigate 4 levels deep every time)
- No bulk operations for repetitive tasks
- No search as an alternative to browsing navigation
- All users see the same onboarding flow regardless of expertise

**Checklist:**
- [ ] Keyboard shortcuts exist for frequent actions
- [ ] Search provides an alternative to navigation
- [ ] Bulk operations available for repetitive tasks
- [ ] Customization options for experienced users
- [ ] Common workflows require minimal steps

---

## H8: Aesthetic and Minimalist Design

Dialogues should not contain information which is irrelevant or rarely needed. Every extra unit of information in a dialogue competes with the relevant units of information and diminishes their relative visibility.

**What to check:**
- Does every element on screen serve a purpose?
- Is information prioritized by relevance?
- Are rarely needed features hidden behind progressive disclosure?
- Is visual noise minimized?

**Common violations:**
- Dashboard shows 20 metrics when 5 are actionable
- Form displays all advanced options by default
- Navigation shows every possible destination at once
- Status messages persist indefinitely instead of auto-dismissing
- Dense tables with no ability to customize visible columns

**Checklist:**
- [ ] Primary content is visually dominant
- [ ] Secondary features use progressive disclosure
- [ ] No redundant or decorative-only elements in task areas
- [ ] Information density is appropriate for the task
- [ ] Rarely used options are hidden until needed

---

## H9: Help Users Recognize, Diagnose, and Recover from Errors

Error messages should be expressed in plain language (no codes), precisely indicate the problem, and constructively suggest a solution.

**What to check:**
- Do error messages explain what went wrong?
- Do error messages suggest how to fix the problem?
- Are errors displayed near the element that caused them?
- Can users recover from errors without starting over?

**Common violations:**
- "An error occurred. Please try again." — no explanation, no guidance
- Form error displayed at top of page, far from the offending field
- Error clears the entire form, forcing the user to re-enter everything
- Validation error message is identical for all failures ("Invalid input")
- Error state provides no next step

**Checklist:**
- [ ] Error messages name the specific problem
- [ ] Error messages suggest a specific fix or next action
- [ ] Errors appear adjacent to the element that caused them
- [ ] Form errors preserve user input
- [ ] Recovery path is clear without restarting the task

---

## H10: Help and Documentation

Even though it is better if the system can be used without documentation, it may be necessary to provide help and documentation. Any such information should be easy to search, focused on the user's task, list concrete steps to be carried out, and not be too large.

**What to check:**
- Is help available in context (where the user needs it)?
- Can users search documentation?
- Are help articles task-focused with concrete steps?
- Is onboarding available for first-time users?

**Common violations:**
- No contextual help — user must leave the app to find documentation
- Help documentation is organized by feature, not by task
- No onboarding or first-run experience
- Tooltips contain jargon rather than explanations
- FAQ is the only help mechanism

**Checklist:**
- [ ] Contextual help is available for complex features
- [ ] Documentation is searchable
- [ ] Help content is task-oriented with step-by-step instructions
- [ ] First-time users receive onboarding guidance
- [ ] Help is accessible without leaving the current context

---

## Evaluation Process

### Per-Screen Evaluation

For each screen in the design:

1. Walk through H1-H10 in order
2. For each heuristic, identify all violations
3. Rate each violation: Cosmetic (0), Minor (1), Major (2), Catastrophic (3)
4. Record: heuristic ID, severity, screen, element, finding, recommendation

### Cross-Screen Evaluation

After individual screens:

1. Check H4 (Consistency) across all screens together
2. Check navigation consistency (H3 + H6)
3. Check error handling consistency (H5 + H9)
4. Check terminology consistency (H2 + H4)

### Scoring

Report findings as counts per severity level. The verdict follows:

| Catastrophic | Major | Verdict |
|-------------|-------|---------|
| 0 | 0 | PASS |
| 0 | > 0 | WARN |
| > 0 | any | FAIL |

---

## Behavioral Science Frameworks

Apply these frameworks during heuristic evaluation to assess whether the design leverages or violates known behavioral principles.

### Cognitive Load Theory

Every UI decision either adds or reduces cognitive load. Evaluate each screen through three load types:

| Load Type | Definition | Design Goal | Violation Signals |
|-----------|-----------|-------------|-------------------|
| **Intrinsic** | Inherent complexity of the task itself | Cannot be reduced; chunk into manageable steps | Multi-step task shown as a single overwhelming form |
| **Extraneous** | Unnecessary complexity added by poor design | Minimize aggressively — this is the designer's responsibility | Visual noise, inconsistent layouts, redundant information, unclear labels |
| **Germane** | Productive effort that builds understanding | Maximize — help users build accurate mental models | Good use of metaphors, progressive disclosure, contextual help, consistent patterns |

**Evaluation checklist:**
- [ ] Complex tasks are chunked into 3-7 steps (Miller's Law)
- [ ] Each screen has a single primary purpose (no competing focal points)
- [ ] Progressive disclosure hides advanced options until needed
- [ ] Related information is co-located (reduces working memory demand)
- [ ] Consistent patterns reduce learning curve (germane load benefit)

### Nudge Theory (Thaler & Sunstein)

Evaluate whether the design uses nudges ethically:

| Nudge Pattern | Ethical Use | Dark Pattern Risk |
|---------------|------------|-------------------|
| **Smart defaults** | Pre-select the option most users want | Pre-select options that benefit the business, not the user |
| **Choice architecture** | Present options in order of user benefit | Bury the free/cheap option; highlight expensive option |
| **Social proof** | Show genuine usage data ("1,200 teams use this") | Fabricated or misleading social proof |
| **Friction reduction** | Remove unnecessary steps from desired actions | Add friction to cancellation/opt-out while making sign-up frictionless |
| **Salience** | Highlight important information | Highlight promotional content while dimming terms/costs |

**Evaluation checklist:**
- [ ] Default selections serve user interest, not business interest
- [ ] All options are equally accessible (no hidden alternatives)
- [ ] Social proof claims are verifiable and genuine
- [ ] Opting out is as easy as opting in
- [ ] Critical information (costs, terms, commitments) is salient, not buried

### BJ Fogg Behavior Model

For features that aim to drive user behavior, evaluate whether all three conditions are met:

```
Behavior = Motivation + Ability + Trigger (when all three converge)
```

| Factor | Evaluation Question | Red Flag |
|--------|-------------------|----------|
| **Motivation** | Does the user genuinely want to perform this action? | Manufactured urgency, fear-based triggers |
| **Ability** | Is the action easy enough given the user's motivation level? | High-friction action with low motivation |
| **Trigger** | Is the prompt timely, visible, and actionable? | Interrupting triggers, notification spam, hidden CTAs |

### Hook Model (Nir Eyal)

For features with engagement loops, evaluate each phase:

| Phase | What It Does | Ethical Boundary |
|-------|-------------|-----------------|
| **Trigger** | External (notification) or internal (emotion) cue to act | Triggers should not exploit anxiety or FOMO |
| **Action** | The simplest behavior in anticipation of reward | Action should deliver genuine value, not just engagement |
| **Variable Reward** | Unpredictable positive reinforcement | Rewards should not mimic gambling mechanics |
| **Investment** | User puts something in (data, effort, content) that improves future experience | Investment should benefit the user, not just create switching costs |

**Evaluation checklist:**
- [ ] Engagement loops serve user goals, not just retention metrics
- [ ] Variable rewards are genuinely valuable (not dopamine traps)
- [ ] Users can disengage without penalty or guilt
- [ ] Investment improves the user's experience, not just the platform's data

---

## Gamification Pattern Review

When the design includes gamification elements, evaluate each pattern:

| Pattern | Good Implementation | Bad Implementation |
|---------|--------------------|--------------------|
| **Progress bars** | Shows genuine completion toward a meaningful goal | Arbitrary "profile completeness" that never reaches 100% |
| **Streaks** | Encourages healthy habits; no harsh penalty for missing a day | Guilt-driven ("Don't break your streak!"); loss aversion exploitation |
| **Achievements** | Rewards mastery and exploration; discoverable | Participation trophies that dilute meaning; hidden requirements |
| **Leaderboards** | Optional, contextual (team/friends); motivates improvement | Public ranking that shames low performers; zero-sum framing |
| **Social proof** | Genuine activity indicators; respects privacy | Manufactured urgency ("3 others viewing this!"); peer pressure |
| **Points/rewards** | Tied to value-creating actions; redeemable | Tied to engagement-only actions; worthless rewards |

**Severity mapping for gamification issues:**
- Dark pattern detected (manipulative) → Catastrophic
- Misleading metrics/social proof → Major
- Ineffective gamification (harmless but useless) → Minor
- Aesthetic gamification concerns → Cosmetic

---

## Customer Experience (CX) Evaluation

Beyond individual screen evaluation, assess the holistic customer experience:

**Cross-feature consistency:**
- [ ] Terminology is consistent across all features (not just within the evaluated feature)
- [ ] Error handling patterns are uniform across the product
- [ ] Navigation mental model is coherent across features

**Journey continuity:**
- [ ] Transitions between features feel seamless (no context loss)
- [ ] User progress is preserved across sessions
- [ ] Cross-device experience is considered (start on mobile, continue on desktop)

**Emotional arc:**
- [ ] First-time experience creates positive first impression
- [ ] Error recovery maintains user confidence (not blame)
- [ ] Success moments are celebrated appropriately (not over-the-top)
