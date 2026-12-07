# Workflow Overview — run

Stages, the skills each stage offers, and the gate that closes it.

```
STAGE 0        STAGE 1        STAGE 2          STAGE 3                     STAGE 4          STAGE 5
RESEARCH  ->   VALIDATE  ->   ARCHITECT  ->    BUILD  ->                   GO TO MARKET ->  ITERATE
                                                                                              |
bp-validate outcome     pm-discovery     [per feature loop]           mk-strategy     cs-feedback
(landscape)    bp-metrics  ur-research      de-brainstorm                seo-strategy    bi-analyze
               fn-model    de-architecture  pm-spec                      mk-content      de-brainstorm
               pipeline    de-brainstorm    ux-design                    mk-email        de-implement
                              lc-check         bi-instrumentation           sl-funnel       checkpoint
                              ops-setup        ds-system                    sl-outreach     fn-track
                                                  mk-content (copy)           pb-strategy     bp-pivot?
                                                  de-implement                pb-post         retro
                                                  de-review
                                                  de-debug (if needed)
                                                  qa-test
                                                  experience-review
                                                  ops-deploy staging
                                                  ops-deploy production
               GATE:          GATE:              GATE:                        GATE:           LOOP
               Go/No-Go       Arch Review        Launch Ready                 GTM Ready
```

Each stage ends with a gate. The AC reviews and approves before moving forward.
