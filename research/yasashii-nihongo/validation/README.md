# Formative validation workspace

## Current state

[SOURCED — local validation] The study is designed but has not been run. As of 2026-08-07, this workspace contains zero participant sessions, zero qualified-domain reviews, zero imported response records, and zero evidence-level upgrades.

[SOURCED — local preflight] Deterministic checks were run across all 120 cases. A non-human semantic/force desk preflight examined 25 candidate pilot cases and produced 18 revisions. This work has `evidence_effect: none`; it is neither target-user evidence nor professional review.

## Hard evidence boundary

[DESIGN PROPOSAL] Only a real record that passes the applicable schema and provenance checks can change evidence status:

- a qualified-domain review can support an `L3_domain_review` claim for the exact reviewed artifact version;
- completed formative sessions with intended users can support an `L4_formative_target_test` claim for the named population, task, channel, and artifact version;
- neither status means universally understandable, legally safe, medically safe, or production ready;
- AI review, readability tools, language teachers, highly proficient comparators, and schema validation cannot substitute for the named evidence.

## Execution order

[DESIGN PROPOSAL]

1. Read [study-protocol.md](study-protocol.md) and obtain the responsible institution's governance determination.
2. Complete qualified review using [domain-review-guide.md](domain-review-guide.md) and [domain-review.schema.json](domain-review.schema.json).
3. Resolve every open critical semantic, force, privacy, safeguarding, and current-procedure issue.
4. Prepare exact stimuli from [pilot-manifest.json](pilot-manifest.json), preserving its corpus hash.
5. Recruit with [recruitment-screener.md](recruitment-screener.md); provide accessible information and consent using [participant-information-template.md](participant-information-template.md).
6. Conduct sessions with [facilitator-guide.md](facilitator-guide.md).
7. Store de-identified observations using [target-response.schema.json](target-response.schema.json).
8. Adjudicate and report with [analysis-and-adjudication.md](analysis-and-adjudication.md).
9. Update [validation-status.json](validation-status.json) only after provenance and completeness checks pass.

## Files

[SOURCED — repository inspection]

- [validation-status.json](validation-status.json): machine-readable zero-state and artifact identity.
- [pilot-manifest.json](pilot-manifest.json): 24 cases, eight domain panels, tasks, audience requirements, and reviewer routing.
- [study-protocol.md](study-protocol.md): objectives, design, safeguards, and evidence gates.
- [facilitator-guide.md](facilitator-guide.md): standardized session conduct and stop rules.
- [recruitment-screener.md](recruitment-screener.md): functional language/context screening without nationality stereotypes.
- [participant-information-template.md](participant-information-template.md): accessible-information and consent template requiring local completion and translation.
- [domain-review-guide.md](domain-review-guide.md): professional review and term-disposition procedure.
- [reviewer-invitation-template.md](reviewer-invitation-template.md): scoped invitation and attachment checklist; not sent.
- [analysis-and-adjudication.md](analysis-and-adjudication.md): scoring, disagreement handling, revision cycles, and reporting.
- [preflight-revisions.json](preflight-revisions.json): permanent audit record of non-human corpus revisions.
- [preflight-report.md](preflight-report.md): deterministic and desk-review results and unresolved blockers.

## Non-human preflight warning

[UNCERTAIN] The absence of an issue in `preflight-report.md` does not establish correctness. The preflight can miss domain errors, cultural effects, comprehension failures, and harms that emerge only with real people in context.
