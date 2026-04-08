# EU AI Act Reference

> **Disclaimer:** This is an informational summary, not legal advice. The EU AI Act is still being phased in — timelines and interpretations may shift. Always consult qualified legal counsel.

## Risk Classification Levels

The EU AI Act uses a risk-based approach with four tiers:

### 1. Unacceptable Risk (Prohibited) — Article 5

AI systems that are **banned outright**:

- Social scoring by public authorities
- Real-time remote biometric identification in public spaces (with narrow law-enforcement exceptions)
- Exploitation of vulnerabilities of specific groups (age, disability)
- Subliminal manipulation causing harm
- Emotion recognition in workplace and education (with exceptions)
- Untargeted scraping for facial recognition databases

### 2. High Risk — Annex III

AI systems in these domains are subject to the **full compliance regime**:

| Domain | Examples |
|--------|----------|
| Biometric identification | Remote identification, categorisation |
| Critical infrastructure | Energy, water, transport safety components |
| Education | Admissions scoring, exam proctoring, learning assessment |
| Employment | CV screening, interview scoring, performance evaluation |
| Essential services | Credit scoring, insurance pricing, social benefits eligibility |
| Law enforcement | Predictive policing, evidence assessment, profiling |
| Migration/Asylum | Lie detection, risk assessment at borders |
| Justice/Democracy | Judicial decision support, election influence |

### 3. Limited Risk — Transparency Obligations Only

- Chatbots: must disclose they are AI
- Deepfakes/synthetic content: must be labelled
- Emotion recognition systems: must inform users
- AI-generated text published as content: must be labelled

### 4. Minimal Risk — No Obligations

- Spam filters, AI-enabled video games, inventory management
- Voluntary codes of conduct encouraged

## High-Risk Requirements (Articles 8-15)

Systems classified as high-risk must meet **all** of these:

| Requirement | Article | What It Means |
|-------------|---------|---------------|
| Risk management system | 9 | Continuous risk identification, estimation, evaluation, mitigation throughout lifecycle |
| Data governance | 10 | Training data must be relevant, representative, free of errors, complete; bias testing required |
| Technical documentation | 11 | Detailed docs: design, development, capabilities, limitations, risk management |
| Record-keeping | 12 | Automatic logging of operations; logs sufficient for post-market monitoring |
| Transparency | 13 | Instructions for use: capabilities, limitations, intended purpose, human oversight requirements |
| Human oversight | 14 | Designed for effective human oversight; ability to override, interrupt, or reverse |
| Accuracy, robustness, cybersecurity | 15 | Validated accuracy levels; resilience to errors, faults, adversarial attacks |

### Compliance Checklist for High-Risk AI

- [ ] Registered in EU database before market placement
- [ ] Conformity assessment completed (self or third-party depending on domain)
- [ ] Quality management system documented
- [ ] Post-market monitoring plan established
- [ ] Serious incident reporting process defined
- [ ] CE marking applied (where applicable)

## Transparency Obligations (Article 52)

Applicable to **all** AI systems regardless of risk level:

| Obligation | When It Applies |
|------------|-----------------|
| AI interaction disclosure | Users must know they are interacting with AI (chatbots, virtual assistants) |
| Synthetic content labelling | AI-generated images, audio, video, text must be machine-readable labelled |
| Emotion recognition notice | Users must be informed when emotion recognition or biometric categorisation is used |
| Deep fake disclosure | Synthetic media depicting real people must be disclosed |

### Technical Implementation

- Include metadata tags in AI-generated content (C2PA, watermarking)
- Display clear "AI-generated" labels in user interfaces
- Log AI involvement in decision-making processes
- Provide opt-out mechanisms where feasible

## General-Purpose AI Models (GPAI) — Articles 52a-52e

Applies to foundation models and large language models:

| Tier | Criteria | Obligations |
|------|----------|-------------|
| All GPAI | Any general-purpose model | Technical documentation, copyright compliance, transparency summary |
| Systemic risk GPAI | >10^25 FLOPs training compute (or Commission designation) | + model evaluation, adversarial testing, incident reporting, cybersecurity measures |

## Timeline (Phased Implementation)

| Date | What Takes Effect |
|------|-------------------|
| August 2024 | Act enters into force |
| February 2025 | Prohibited AI practices banned |
| August 2025 | GPAI model obligations apply; governance structure operational |
| August 2026 | High-risk AI system requirements fully applicable |
| August 2027 | Obligations for high-risk AI embedded in regulated products |

### Penalties

| Violation | Maximum Fine |
|-----------|-------------|
| Prohibited AI practices | 35M EUR or 7% global turnover |
| High-risk non-compliance | 15M EUR or 3% global turnover |
| Incorrect information to authorities | 7.5M EUR or 1.5% global turnover |

## Practical Assessment Questions

When checking a project for AI Act compliance:

1. Does the system use AI as defined by the Act (machine learning, logic-based, statistical)?
2. Is it deployed in or targeting the EU market?
3. Does it fall into any prohibited category?
4. Is it in a high-risk domain per Annex III?
5. Does it generate synthetic content or interact directly with users?
6. Is it a general-purpose AI model? If so, what is the training compute?
